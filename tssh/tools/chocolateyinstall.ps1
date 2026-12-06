$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url32       = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.29/tssh_0.1.29_windows_i386.zip'
$url64       = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.29/tssh_0.1.29_windows_x86_64.zip'
$urlARM      = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.29/tssh_0.1.29_windows_aarch64.zip'
$checksum32  = 'd097d043f0140499f4a205b33336fcb9475806f88843933933f87a98f8f380c7'
$checksum64  = '8243cae788eb0b4daee4c99514699a0974545b9d1952a7aad2bb016f93992ed2'
$checksumARM = 'd417822ddb8f84a548a80ab1b174bbf4f25c41c17fc019e4a7b247b518f2e665'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir
  url           = $url32
  url64bit      = $url64
  checksum      = $checksum32
  checksumType  = 'sha256'
  checksum64    = $checksum64
  checksumType64= 'sha256'
  specificFolder= 'tssh_*'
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
