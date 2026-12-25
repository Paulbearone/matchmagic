# Build a portable Windows package for MatchMagic without electron-builder.
# Reproducible: copies the Electron runtime, drops the app into resources/app,
# renames the executable, and zips the folder.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$electronDir = Join-Path $root 'electron'
$dist = Join-Path $electronDir 'node_modules\electron\dist'
$buildRoot = Join-Path $electronDir 'build-win'
$pkgDir = Join-Path $buildRoot 'MatchMagic'
$distOut = Join-Path $electronDir 'dist'

if (Test-Path $buildRoot) { Remove-Item -Recurse -Force $buildRoot }
New-Item -ItemType Directory -Force -Path $pkgDir | Out-Null

# 1. Copy Electron runtime
Copy-Item -Recurse -Force (Join-Path $dist '*') $pkgDir

# 2. Place app code under resources/app
$appDir = Join-Path $pkgDir 'resources\app'
New-Item -ItemType Directory -Force -Path $appDir | Out-Null
Copy-Item -Force (Join-Path $electronDir 'main.js') $appDir
Copy-Item -Force (Join-Path $electronDir 'package.json') $appDir
Copy-Item -Recurse -Force (Join-Path $root 'web') (Join-Path $appDir 'web')

# 3. Remove the default app so our app loads
$defaultAsar = Join-Path $pkgDir 'resources\default_app.asar'
if (Test-Path $defaultAsar) { Remove-Item -Force $defaultAsar }

# 4. Rename executable
Rename-Item (Join-Path $pkgDir 'electron.exe') 'MatchMagic.exe'

# 5. Zip
if (Test-Path $distOut) { Remove-Item -Recurse -Force $distOut }
New-Item -ItemType Directory -Force -Path $distOut | Out-Null
$zip = Join-Path $distOut 'MatchMagic-Windows-portable.zip'
Compress-Archive -Path $pkgDir -DestinationPath $zip -Force

Write-Host "Portable package: $zip"
