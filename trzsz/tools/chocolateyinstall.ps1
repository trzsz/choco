$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url32       = 'https://github.com/trzsz/trzsz-go/releases/download/v1.2.2/trzsz_1.2.2_windows_i386.zip'
$url64       = 'https://github.com/trzsz/trzsz-go/releases/download/v1.2.2/trzsz_1.2.2_windows_x86_64.zip'
$urlARM      = 'https://github.com/trzsz/trzsz-go/releases/download/v1.2.2/trzsz_1.2.2_windows_aarch64.zip'
$checksum32  = 'f09fe658fdc8882c087f52dfd2a778967c977ad1188172bc05090e8f85cd7724'
$checksum64  = '48ae6a2234bddc28612f205aa9373d3d1e92857bcb965acdf457bca6041582fd'
$checksumARM = '678179563d1a03915746b5e126c27fbee657667cd01e63a6fbc7bf4c9f653c1e'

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
