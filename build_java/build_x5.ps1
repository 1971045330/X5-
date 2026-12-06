$ErrorActionPreference = 'Stop'
$base = 'C:\Users\Administrator\Documents\Trae-CN\temp_20261206_02'
$jdk  = Join-Path $base 'tools\jdk17\jdk-17.0.21.1+2\bin'
$javac = Join-Path $jdk 'javac.exe'
$java  = Join-Path $jdk 'java.exe'
$jarsigner = Join-Path $jdk 'jarsigner.exe'
$androidJar = Join-Path $base 'tools\sdk\android.jar'
$r8jar = Join-Path $base 'tools\sdk\r8.jar'
$apktool = Join-Path $base 'tools\apktool.jar'
$ks = Join-Path $base 'tools\x5-release.keystore'

$bj = Join-Path $base 'build_java'
$srcRoot = Join-Path $base 'src_all\launcher\app\src\main\java'
$genR = Join-Path $bj 'gen\io\github\ybshayu\ns\R.java'
$outDir = Join-Path $bj 'out'
$dexDir = Join-Path $bj 'dex'
$sourcesTxt = Join-Path $bj 'sources.txt'
$classesTxt = Join-Path $bj 'classes.txt'
$rebuilt = Join-Path $bj 'rebuilt.apk'
$unsigned = Join-Path $base 'X5Launcher_v1.2.0_unsigned.apk'
$finalApk = Join-Path $base 'X5Launcher_v1.2.0.apk'

$ascii = New-Object System.Text.ASCIIEncoding

function Check($label, $code) {
    if ($code -ne 0) { throw ("STEP FAILED: " + $label + " (exit " + $code + ")") }
    Write-Output ("[ok] " + $label)
}

# ---------- 1. 生成 sources.txt（含新增 OtaClient.java） ----------
$srcs = Get-ChildItem -Path $srcRoot -Recurse -Filter *.java | ForEach-Object { $_.FullName }
$srcs += $genR
[System.IO.File]::WriteAllLines($sourcesTxt, $srcs, $ascii)
Write-Output ("sources: " + $srcs.Count + " files")

# ---------- 2. 清空旧 class，重新编译 ----------
if (Test-Path $outDir) { Remove-Item $outDir -Recurse -Force }
New-Item -ItemType Directory -Force $outDir | Out-Null
& $javac -encoding UTF-8 -source 1.8 -target 1.8 -nowarn `
    -classpath $androidJar -d $outDir "@$sourcesTxt"
Check "javac" $LASTEXITCODE

# ---------- 3. 生成 classes.txt 并 d8 ----------
$cls = Get-ChildItem -Path $outDir -Recurse -Filter *.class | ForEach-Object { $_.FullName }
[System.IO.File]::WriteAllLines($classesTxt, $cls, $ascii)
Write-Output ("classes: " + $cls.Count + " files")
if (Test-Path $dexDir) { Remove-Item $dexDir -Recurse -Force }
New-Item -ItemType Directory -Force $dexDir | Out-Null
& $java -cp $r8jar com.android.tools.r8.D8 --min-api 19 --release --no-desugaring `
    --output $dexDir "@$classesTxt"
Check "d8" $LASTEXITCODE
if (-not (Test-Path (Join-Path $dexDir 'classes.dex'))) { throw "classes.dex not produced" }

# ---------- 4. apktool 回包（重编 resources.arsc / 图标 / 清单 / assets） ----------
if (Test-Path $rebuilt) { Remove-Item $rebuilt -Force }
& $java -jar $apktool b (Join-Path $base 'decompiled') -o $rebuilt
Check "apktool b" $LASTEXITCODE

# ---------- 5. 打包：用 rebuilt.apk 的资源，替换 classes.dex，去掉旧签名 ----------
if (Test-Path $unsigned) { Remove-Item $unsigned -Force }
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zin = [System.IO.Compression.ZipFile]::OpenRead($rebuilt)
$zout = [System.IO.Compression.ZipFile]::Open($unsigned, [System.IO.Compression.ZipArchiveMode]::Create)
foreach ($e in $zin.Entries) {
    $name = $e.FullName
    if ($name -eq 'classes.dex') { continue }
    if ($name -match '^META-INF/.*\.(SF|RSA|DSA|MF)$') { continue }
    $level = [System.IO.Compression.CompressionLevel]::Optimal
    if ($name -eq 'resources.arsc' -or $name.EndsWith('.png')) {
        $level = [System.IO.Compression.CompressionLevel]::NoCompression
    }
    $ne = $zout.CreateEntry($name, $level)
    $si = $e.Open(); $so = $ne.Open(); $si.CopyTo($so); $so.Dispose(); $si.Dispose()
}
$dexBytes = [System.IO.File]::ReadAllBytes((Join-Path $dexDir 'classes.dex'))
$de = $zout.CreateEntry('classes.dex', [System.IO.Compression.CompressionLevel]::Optimal)
$ds = $de.Open(); $ds.Write($dexBytes, 0, $dexBytes.Length); $ds.Dispose()
$zout.Dispose(); $zin.Dispose()
Write-Output ("packed unsigned: " + (Get-Item $unsigned).Length)

# ---------- 6. 固化签名（x5-release.keystore，别名 x5） ----------
Copy-Item $unsigned $finalApk -Force
& $jarsigner -verbose -sigalg SHA256withRSA -digestalg SHA-256 `
    -keystore $ks -storepass x5desk2026 -keypass x5desk2026 $finalApk x5
Check "jarsigner" $LASTEXITCODE

# ---------- 7. 校验 ----------
& $jarsigner -verify $finalApk
Check "verify" $LASTEXITCODE
Write-Output ("FINAL: " + $finalApk + "  (" + (Get-Item $finalApk).Length + " bytes)")
