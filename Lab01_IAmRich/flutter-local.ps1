# Dùng SDK hiện có, tránh launcher flutter.bat đang bị treo trên máy này.
# Ví dụ: .\flutter-local.ps1 run -d chrome
$ErrorActionPreference = 'Stop'
$flutterCommand = Get-Command flutter -ErrorAction Stop
$flutterSdk = Split-Path (Split-Path $flutterCommand.Source -Parent) -Parent
$dartExecutable = Join-Path $flutterSdk 'bin/cache/dart-sdk/bin/dart.exe'
$flutterTool = Join-Path $flutterSdk 'bin/cache/flutter_tools.snapshot'

if (!(Test-Path -LiteralPath $dartExecutable) -or !(Test-Path -LiteralPath $flutterTool)) {
    throw 'Khong tim thay Flutter SDK da khoi tao. Hay cai dat Flutter SDK truoc.'
}

Push-Location $PSScriptRoot
try {
    & $dartExecutable $flutterTool @args
    $flutterExitCode = $LASTEXITCODE
} finally {
    Pop-Location
}
exit $flutterExitCode

