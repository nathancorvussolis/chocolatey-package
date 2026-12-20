$packageName = 'CorvusSKK'
$installerType = 'exe'
$url = 'https://github.com/nathancorvussolis/corvusskk/releases/download/3.3.7/corvusskk-3.3.7.exe'
$checksum = '4F012219CEB4C7EF0EB2A5AAA01F19CD0F0BEE9F3C71045F1999FE2D9B9C5CF1'
$checksumType = 'sha256'
$silentArgs = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
$validExitCodes = @(0)

$osVersion = [version](Get-WmiObject Win32_OperatingSystem).Version

if ($osVersion -lt [version]"10.0.14393") {
  Write-Warning "$packageName supports Windows 10 version 1607 build 14393 or later."
  return
}

Install-ChocolateyPackage `
  -PackageName "$packageName" `
  -FileType "$installerType" `
  -Url "$url" `
  -Checksum "$checksum" `
  -ChecksumType "$checksumType" `
  -SilentArgs "$silentArgs" `
  -ValidExitCodes $validExitCodes

Write-Warning "$packageName requires to restart Windows for complete installation."
