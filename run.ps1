$ErrorActionPreference = 'Stop'
$arvex = "C:\Arvex"

# Se ja existe, abre direto
if (Test-Path "$arvex\Arvex\Arvex.exe") {
    Write-Host "Arvex encontrado! Abrindo..." -ForegroundColor Green
    Start-Process "$arvex\Arvex\Arvex.exe"
    exit
}

# Senao, baixa e instala
Write-Host ""
Write-Host "  ==============================================" -ForegroundColor Cyan
Write-Host "    Arvex - Setup & Deploy de Estacoes Windows" -ForegroundColor Cyan
Write-Host "  ==============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Baixando Arvex..." -ForegroundColor Yellow
$zip = "$env:temp\Arvex.zip"
iwr -useb 'https://github.com/ArleySilvestre/Arvex/releases/download/aplicativoArvex/Arvex.zip' -OutFile $zip

Write-Host "  Extraindo..." -ForegroundColor Yellow
Expand-Archive $zip $arvex -Force

Write-Host "  Iniciando Arvex..." -ForegroundColor Green
Write-Host ""
Start-Process "$arvex\Arvex\Arvex.exe"
