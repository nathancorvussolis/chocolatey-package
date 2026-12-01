$packageName = 'CorvusSKK'
$installerType = 'exe'
$url = 'https://github.com/nathancorvussolis/corvusskk/releases/download/3.3.6/corvusskk-3.3.6.exe'
$checksum = '038B2A0B4FDF59E2E97720461B84F5840E05AD4AE07B8B82ED93728B6A19DEFF'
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
