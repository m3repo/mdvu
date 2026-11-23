$ErrorActionPreference = 'Stop'

# Inno Setup uninstall key: "{AppId}_is1" - the AppId never changes.
$productCode = '{A68AE7FC-AD4A-40A6-926C-5014065587CD}_is1'
$key = Get-UninstallRegistryKey -SoftwareName 'mdV*' |
  Where-Object { $_.PSChildName -eq $productCode } | Select-Object -First 1

if (-not $key) {
  Write-Warning 'mdVu is not registered as installed - nothing to uninstall.'
  return
}

$uninstaller = $key.UninstallString.Trim('"')
Uninstall-ChocolateyPackage -PackageName $env:ChocolateyPackageName -FileType 'exe' `
  -File $uninstaller -SilentArgs '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART' -ValidExitCodes @(0)
