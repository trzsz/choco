$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url32       = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.28/tssh_0.1.28_windows_i386.zip'
$url64       = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.28/tssh_0.1.28_windows_x86_64.zip'
$urlARM      = 'https://github.com/trzsz/trzsz-ssh/releases/download/v0.1.28/tssh_0.1.28_windows_aarch64.zip'
$checksum32  = '1c04c52d82412280d48d63d14f18b9477281e5722e7c59a868b8d9c9349b1d87'
$checksum64  = 'c2e87636ba4dc0aee2e246f331c45b194fd0e305b08598647a5e2c6fbebc4c53'
$checksumARM = 'ae50db62929afcf4b294dca86224eb9e904811f8121d201c4a2e7c488519341f'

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
