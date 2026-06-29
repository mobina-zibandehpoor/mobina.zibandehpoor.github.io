# Start HugoBlox local preview (http://localhost:1313)
# If PowerShell blocks this script, use: start-preview.cmd
# Or run directly: pnpm.cmd dev
$ErrorActionPreference = "Stop"
$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")

Set-Location $PSScriptRoot

Write-Host "Checking tools..." -ForegroundColor Cyan
node --version
pnpm --version
hugo version

if (-not (Test-Path "node_modules\@tailwindcss\cli")) {
    Write-Host "Installing dependencies..." -ForegroundColor Yellow
    corepack enable 2>$null
    corepack prepare pnpm@10.14.0 --activate 2>$null
    pnpm install
}

Write-Host ""
Write-Host "Starting preview at http://localhost:1313/" -ForegroundColor Green
Write-Host "Keep this window open. Press Ctrl+C to stop." -ForegroundColor Gray
Write-Host ""

pnpm dev
