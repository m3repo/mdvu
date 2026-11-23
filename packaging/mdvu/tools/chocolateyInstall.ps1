$ErrorActionPreference = 'Stop'

# The signed setup is embedded in this package (mdVu is the maintainer's own
# software), so there is nothing to download and no checksum to maintain.
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$setup = Get-ChildItem -Path $toolsDir -Filter 'mdvu-*-setup.exe' | Select-Object -First 1
if (-not $setup) { throw "Setup not found in $toolsDir" }

# Package parameters map to the tasks of the Inno Setup installer.
$pp = Get-PackageParameters
$tasks = @()
if ($pp['NoAssociation']) { $tasks += '!assoc' }
if ($pp['NoDocs'])        { $tasks += '!docs' }
if ($pp['DesktopIcon'])   { $tasks += 'desktopicon' }

$silentArgs = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
if ($tasks) { $silentArgs += " /MERGETASKS=""$($tasks -join ',')""" }

Install-ChocolateyInstallPackage -PackageName $env:ChocolateyPackageName `
  -FileType 'exe' -File $setup.FullName -SilentArgs $silentArgs -ValidExitCodes @(0)

# Do not keep a second copy of the setup in the Chocolatey lib folder.
Remove-Item -LiteralPath $setup.FullName -Force -ErrorAction SilentlyContinue
