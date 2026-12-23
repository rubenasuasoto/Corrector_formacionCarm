param(
    [switch]$Instalacion,
    [switch]$SinPruebaOffline,
    [switch]$SinEndpoints
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Root = $ScriptDir
$RepoRoot = [IO.Path]::GetFullPath((Join-Path $ScriptDir "..\.."))
if (Test-Path -LiteralPath (Join-Path $RepoRoot "VERSION") -PathType Leaf) { $Root = $RepoRoot }
Set-Location -LiteralPath $Root

$VenvPython = Join-Path $Root ".venv\Scripts\python.exe"
if (-not (Test-Path $VenvPython)) {
    Write-Host "No existe .venv. Ejecuta primero instalar_windows.cmd" -ForegroundColor Red
    exit 1
}

$ArgsList = @("verificar_app.py")
if ($Instalacion) {
    $ArgsList += "--instalacion"
}
if ($SinPruebaOffline) {
    $ArgsList += "--sin-prueba-offline"
}
if ($SinEndpoints) {
    $ArgsList += "--sin-endpoints"
}

& $VenvPython @ArgsList
exit $LASTEXITCODE
