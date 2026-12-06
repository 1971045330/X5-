$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$apk = 'C:\Users\Administrator\Documents\Trae-CN\temp_20261206_02\X5Launcher_v1.1.0.apk'
$z = [System.IO.Compression.ZipFile]::OpenRead($apk)

function Get-Bytes($name) {
    $e = $z.GetEntry($name); if (-not $e) { return $null }
    $s = $e.Open(); $ms = New-Object System.IO.MemoryStream; $s.CopyTo($ms); $s.Dispose()
    return $ms.ToArray()
}
function Has-Bytes($data, $pat) {
    if ($null -eq $data) { return $false }
    for ($i=0; $i -le $data.Length - $pat.Length; $i++) {
        $ok = $true
        for ($j=0; $j -lt $pat.Length; $j++) { if ($data[$i+$j] -ne $pat[$j]) { $ok=$false; break } }
        if ($ok) { return $true }
    }
    return $false
}
function Ascii($s) { return [System.Text.Encoding]::ASCII.GetBytes($s) }
function Utf8($s) { return [System.Text.Encoding]::UTF8.GetBytes($s) }

$dex = Get-Bytes 'classes.dex'
Write-Output ("dex size: " + $dex.Length)
Write-Output ("  contains OtaClient         : " + (Has-Bytes $dex (Ascii 'OtaClient')))
Write-Output ("  contains X5_update.apk     : " + (Has-Bytes $dex (Ascii 'X5_update.apk')))
Write-Output ("  contains UPDATE_URL host   : " + (Has-Bytes $dex (Ascii 'raw.githubusercontent.com')))
Write-Output ("  contains announcement CN   : " + (Has-Bytes $dex (Utf8 ([char]0x5f00 + [char]0x6e90 + [char]0x514d + [char]0x8d39))))
Write-Output ("  no HsaeService IVehicle    : " + (-not (Has-Bytes $dex (Ascii 'IVehicle'))))

$arsc = Get-Bytes 'resources.arsc'
Write-Output ("arsc contains 'X5'           : " + (Has-Bytes $arsc (Ascii 'X5')))
Write-Output ("arsc contains X5桌面(utf8)   : " + (Has-Bytes $arsc (Utf8 ('X5' + [char]0x684c + [char]0x9762))))
Write-Output ("arsc contains X5桌面(utf16le): " + (Has-Bytes $arsc ([System.Text.Encoding]::Unicode.GetBytes('X5' + [char]0x684c + [char]0x9762))))

$icon = Get-Bytes 'res/mipmap/ic_launcher.png'
Write-Output ("icon size in apk             : " + $icon.Length)

$man = Get-Bytes 'AndroidManifest.xml'
Write-Output ("manifest has INSTALL_PACKAGES: " + (Has-Bytes $man (Ascii 'REQUEST_INSTALL_PACKAGES')))

$z.Dispose()
Write-Output "DONE"
