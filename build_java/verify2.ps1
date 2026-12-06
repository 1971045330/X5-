$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$base = 'C:\Users\Administrator\Documents\Trae-CN\temp_20261206_02'

function EntryBytes($zip, $name) {
    $e = $zip.GetEntry($name); if (-not $e) { return $null }
    $s = $e.Open(); $ms = New-Object System.IO.MemoryStream; $s.CopyTo($ms); $s.Dispose(); return $ms.ToArray()
}
function Has($data, $pat) {
    if ($null -eq $data) { return $false }
    for ($i=0; $i -le $data.Length - $pat.Length; $i++) {
        $ok=$true; for ($j=0; $j -lt $pat.Length; $j++) { if ($data[$i+$j] -ne $pat[$j]) {$ok=$false;break} }
        if ($ok) { return $true }
    }; return $false
}
$A = [System.Text.Encoding]::ASCII
$U = [System.Text.Encoding]::Unicode   # UTF-16LE
$U8 = [System.Text.Encoding]::UTF8

$final = [System.IO.Compression.ZipFile]::OpenRead((Join-Path $base 'X5Launcher_v1.1.0.apk'))
$man = EntryBytes $final 'AndroidManifest.xml'
Write-Output "== AndroidManifest (binary) =="
foreach ($s in @('REQUEST_INSTALL_PACKAGES','INTERNET','WRITE_EXTERNAL_STORAGE','1.1.0')) {
    Write-Output ("  {0,-28} ascii={1}  utf16le={2}" -f $s, (Has $man ($A.GetBytes($s))), (Has $man ($U.GetBytes($s))))
}
Write-Output ("  label X5桌面 utf16le        : " + (Has $man ($U.GetBytes('X5'+[char]0x684c+[char]0x9762))))
Write-Output ("  label X5桌面 utf8           : " + (Has $man ($U8.GetBytes('X5'+[char]0x684c+[char]0x9762))))
$final.Dispose()

# 对比图标：原始 APK vs 我们生成 vs 最终 APK 内
$orig  = [System.IO.Compression.ZipFile]::OpenRead((Join-Path $base 'NisaLauncher_v1.0.1.apk'))
$origIcon = EntryBytes $orig 'res/mipmap/ic_launcher.png'
$orig.Dispose()
$final2 = [System.IO.Compression.ZipFile]::OpenRead((Join-Path $base 'X5Launcher_v1.1.0.apk'))
$newIcon = EntryBytes $final2 'res/mipmap/ic_launcher.png'
$final2.Dispose()
$gen = [System.IO.File]::ReadAllBytes((Join-Path $base 'decompiled\res\mipmap\ic_launcher.png'))
Write-Output "== ic_launcher.png sizes =="
Write-Output ("  original apk : " + $origIcon.Length)
Write-Output ("  generated    : " + $gen.Length)
Write-Output ("  final apk    : " + $newIcon.Length)
$sha = [System.Security.Cryptography.SHA256]::Create()
Write-Output ("  final==original (sha256)   : " + (([BitConverter]::ToString($sha.ComputeHash($newIcon))) -eq ([BitConverter]::ToString($sha.ComputeHash($origIcon)))))
# 解码最终图标确认尺寸 192x192
Add-Type -AssemblyName System.Drawing
$ms = New-Object System.IO.MemoryStream(,$newIcon)
$bmp = [System.Drawing.Image]::FromStream($ms)
Write-Output ("  final icon dims            : " + $bmp.Width + "x" + $bmp.Height)
$bmp.Dispose(); $ms.Dispose()
Write-Output "DONE"
