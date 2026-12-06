$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url32       = 'https://github.com/trzsz/trzsz-go/releases/download/v1.2.1/trzsz_1.2.1_windows_i386.zip'
$url64       = 'https://github.com/trzsz/trzsz-go/releases/download/v1.2.1/trzsz_1.2.1_windows_x86_64.zip'
$urlARM      = 'https://github.com/trzsz/trzsz-go/releases/download/v1.2.1/trzsz_1.2.1_windows_aarch64.zip'
$checksum32  = 'bf79b4a5e9f17b416e3537ad54079a4bb3136dbfe7ab44f50b81b0869df98ae0'
$checksum64  = '3c88645d69b5a75b7258beceed361df33923ac0deab50e7e51837f2b0f0022f9'
$checksumARM = 'cc4ec00dcdb8ad7a2f1343bd471c7bc6ea8987aaaf635dd4e753a4eb60d3af21'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir
  url           = $url32
  url64bit      = $url64
  checksum      = $checksum32
  checksumType  = 'sha256'
  checksum64    = $checksum64
  checksumType64= 'sha256'
  specificFolder= 'trzsz_*'
}

# 0 = x86, 9 = x64, 12 = ARM64
$cpuArch = (Get-CimInstance Win32_Processor -ErrorAction SilentlyContinue | Select-Object -First 1).Architecture
$isArm64 = ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') -or ($env:PROCESSOR_ARCHITEW6432 -eq 'ARM64') -or ($cpuArch -eq 12)
if ($isArm64) {
  Write-Host "Detected ARM64 architecture, using ARM64 build"
  $packageArgs.url64bit = $urlARM
  $packageArgs.checksum64 = $checksumARM
}

Install-ChocolateyZipPackage @packageArgs
