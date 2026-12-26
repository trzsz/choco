$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url32       = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.30/tssh_0.1.30_windows_i386.zip'
$url64       = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.30/tssh_0.1.30_windows_x86_64.zip'
$urlARM      = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.30/tssh_0.1.30_windows_aarch64.zip'
$checksum32  = 'd0214a8e366d5262cbb46773a412a4a0bb85fcd243d2c08cac1be46f90f5784a'
$checksum64  = 'cf183eabe6c402c1ce2aa734d4d4a7abe9d50a287c505a757f41b577eeaa8e39'
$checksumARM = 'a262338bd75d2f01f49e57fbe61141e1ae4e498b2f44dd081267c8eaa400c379'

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
