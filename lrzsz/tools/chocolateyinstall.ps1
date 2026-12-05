$ErrorActionPreference = 'Stop'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$url64      = 'https://github.com/trzsz/lrzsz/releases/download/v0.13.1/lrzsz_0.13.1_windows_x86_64.zip'
$checksum64 = 'a662b410992e937f1074f822575d63a88a54230edbecb4ff7d0d23c1f4f4ec19'

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  unzipLocation = $toolsDir
  url64bit      = $url64
  checksum64    = $checksum64
  checksumType64= 'sha256'
  specificFolder= 'lrzsz_*'
}

Install-ChocolateyZipPackage @packageArgs
