$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$base = 'C:\Users\Administrator\Documents\Trae-CN\temp_20261206_02'

function PixelsSha($bytes) {
    $ms = New-Object System.IO.MemoryStream(,$bytes)
    $bmp = New-Object System.Drawing.Bitmap([System.Drawing.Image]::FromStream($ms))
    $w=$bmp.Width; $h=$bmp.Height
    $rect = New-Object System.Drawing.Rectangle 0,0,$w,$h
    $data = $bmp.LockBits($rect, [System.Drawing.Imaging.ImageLockMode]::ReadOnly, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
    $len = [Math]::Abs($data.Stride) * $h
    $raw = New-Object byte[] $len
    [System.Runtime.InteropServices.Marshal]::Copy($data.Scan0, $raw, 0, $len)
    $bmp.UnlockBits($data)
    $bmp.Dispose(); $ms.Dispose()
    $sha = [System.Security.Cryptography.SHA256]::Create()
    return ($w, $h, ([BitConverter]::ToString($sha.ComputeHash($raw))))
}

# 从最终 APK 取出图标
$z = [System.IO.Compression.ZipFile]::OpenRead((Join-Path $base 'X5Launcher_v1.1.0.apk'))
$e = $z.GetEntry('res/mipmap/ic_launcher.png')
$s = $e.Open(); $m = New-Object System.IO.MemoryStream; $s.CopyTo($m); $s.Dispose(); $z.Dispose()
$apkBytes = $m.ToArray()

$genBytes = [System.IO.File]::ReadAllBytes((Join-Path $base 'decompiled\res\mipmap\ic_launcher.png'))

$a = PixelsSha $apkBytes
$b = PixelsSha $genBytes
Write-Output ("apk icon     : {0}x{1}  sha={2}" -f $a[0],$a[1],$a[2])
Write-Output ("generated    : {0}x{1}  sha={2}" -f $b[0],$b[1],$b[2])
Write-Output ("pixels identical: " + ($a[2] -eq $b[2]))
Write-Output "DONE"
