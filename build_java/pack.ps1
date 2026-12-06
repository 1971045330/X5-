$ErrorActionPreference = 'Stop'
$base = 'C:\Users\Administrator\Documents\Trae-CN\temp_20261206_02'
$srcApk = Join-Path $base 'NisaLauncher_v1.0.1.apk'
$dex = Join-Path $base 'build_java\dex\classes.dex'
$dstApk = Join-Path $base 'NisaLauncher_v1.0.1_onstyle_unsigned.apk'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

if (Test-Path $dstApk) { Remove-Item $dstApk -Force }

$zin = [System.IO.Compression.ZipFile]::OpenRead($srcApk)
$zout = [System.IO.Compression.ZipFile]::Open($dstApk, [System.IO.Compression.ZipArchiveMode]::Create)

function Copy-Entry($entry, $zipOut) {
    $name = $entry.FullName
    if ($name -eq 'classes.dex') { return }
    if ($name -match '^META-INF/.*\.(SF|RSA|DSA|MF)$') { return }
    $level = [System.IO.Compression.CompressionLevel]::Optimal
    if ($name -eq 'resources.arsc' -or $name.EndsWith('.png')) {
        $level = [System.IO.Compression.CompressionLevel]::NoCompression
    }
    $newEntry = $zipOut.CreateEntry($name, $level)
    if ($entry.LastWriteTime) { $newEntry.LastWriteTime = $entry.LastWriteTime }
    $in = $entry.Open()
    $out = $newEntry.Open()
    $in.CopyTo($out)
    $out.Dispose(); $in.Dispose()
}

foreach ($e in $zin.Entries) { Copy-Entry $e $zout }

# new classes.dex
$dexEntry = $zout.CreateEntry('classes.dex', [System.IO.Compression.CompressionLevel]::Optimal)
$out = $dexEntry.Open()
$bytes = [System.IO.File]::ReadAllBytes($dex)
$out.Write($bytes, 0, $bytes.Length)
$out.Dispose()

$zout.Dispose()
$zin.Dispose()
Write-Output ("packed: " + (Get-Item $dstApk).Length)
