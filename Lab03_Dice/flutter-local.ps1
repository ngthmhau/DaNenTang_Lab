# Gọi Flutter SDK trực tiếp trong trường hợp flutter.bat bị treo.
$ErrorActionPreference = 'Stop'
$flutterCommand = Get-Command flutter -ErrorAction Stop
$flutterSdk = Split-Path (Split-Path $flutterCommand.Source -Parent) -Parent
$dartExecutable = Join-Path $flutterSdk 'bin/cache/dart-sdk/bin/dart.exe'
$flutterTool = Join-Path $flutterSdk 'bin/cache/flutter_tools.snapshot'
Push-Location $PSScriptRoot
try {
    & $dartExecutable $flutterTool @args
    $flutterExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
exit $flutterExitCode

