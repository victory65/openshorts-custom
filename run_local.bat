@echo off
echo 🚀 Starting OpenShorts Local Video Clipper...

:: 1. Start Backend in a separate window
echo 🐍 Starting Backend API server on port 8000...
start "OpenShorts Backend" cmd /k "call D:\ml_projects\ml_venv\Scripts\activate.bat && python -m uvicorn app:app --host 0.0.0.0 --port 8000"

:: 2. Start Frontend Dashboard in this window
echo 📦 Starting Frontend Dashboard...
cd dashboard
if not exist node_modules (
    echo Installing frontend packages...
    call npm install
)
call npm run dev
