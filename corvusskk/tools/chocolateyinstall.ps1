$packageName = 'CorvusSKK'
$installerType = 'exe'
$url = 'https://github.com/nathancorvussolis/corvusskk/releases/download/3.3.5/corvusskk-3.3.5.exe'
$checksum = '7E22FDBCAE55A3EC08C01901B6C60776E3E6D20AF9D5F02A6F35DAB638F7CFFC'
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
