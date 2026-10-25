$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url32       = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.27/tssh_0.1.27_windows_i386.zip'
$url64       = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.27/tssh_0.1.27_windows_x86_64.zip'
$urlARM      = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.27/tssh_0.1.27_windows_aarch64.zip'
$checksum32  = '1dd70e2e32cf76fe391d9bd1931e178d1c4663fa4f02386765be113906c8fb2c'
$checksum64  = '7d71f7103f0c9575ed4be259f6c22528dd0eaed20a72560173ccc4f4b8ba8a52'
$checksumARM = '826281f6a111ce290062bc3125c3d5c075916763536a30b6100460f372b6c8e3'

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
