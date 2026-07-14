# Run with: .\run_local.ps1
Write-Host "🚀 Starting OpenShorts Local Video Clipper..." -ForegroundColor Green

# 1. Start Backend API Server
Write-Host "🐍 Starting Backend API server on port 8000..." -ForegroundColor Cyan
$backendJob = Start-Process -FilePath "D:\ml_projects\ml_venv\Scripts\python.exe" -ArgumentList "-m", "uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000" -PassThru -NoNewWindow

# 2. Start Frontend Dashboard
Write-Host "📦 Starting Frontend Dashboard..." -ForegroundColor Cyan
Set-Location "dashboard"

if (-not (Test-Path "node_modules")) {
    Write-Host "Installing frontend packages..." -ForegroundColor Yellow
    npm install
}

try {
    # Blocks and runs frontend
    npm run dev
} finally {
    # Stop backend process when frontend exits or is terminated
    Write-Host "`nStopping backend server..." -ForegroundColor Red
    Stop-Process -Id $backendJob.Id -Force
    Set-Location ..
}
