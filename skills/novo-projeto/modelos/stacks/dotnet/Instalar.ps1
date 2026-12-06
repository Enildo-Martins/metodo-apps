# Compila o app e instala em .\app (pasta ignorada pelo Git).
# Uso: .\scripts\Instalar.ps1 [-Atalho]
param(
    [switch]$Atalho  # cria atalho no Menu Iniciar
)
$ErrorActionPreference = 'Stop'
$raiz    = Split-Path -Parent $PSScriptRoot
$projeto = Join-Path $raiz 'src\<Projeto>\<Projeto>.csproj'   # ajuste o caminho
$destino = Join-Path $raiz 'app'
$exe     = Join-Path $destino '<Projeto>.exe'                  # ajuste o nome

Write-Host "Compilando..." -ForegroundColor Cyan
dotnet publish $projeto -c Release -r win-x64 --self-contained false -o $destino
if ($LASTEXITCODE -ne 0) { throw "Falha ao compilar." }

if ($Atalho) {
    $menu = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\<Projeto>.lnk'
    $ws = New-Object -ComObject WScript.Shell
    $lnk = $ws.CreateShortcut($menu)
    $lnk.TargetPath = $exe
    $lnk.Save()
    Write-Host "Atalho criado no Menu Iniciar." -ForegroundColor Green
}

Write-Host "Instalado em $destino" -ForegroundColor Green
