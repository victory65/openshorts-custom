#!/bin/bash

# Exit handlers to clean up background processes on termination
cleanup() {
    echo -e "\nStopping backend and frontend..."
    kill $(jobs -p) 2>/dev/null
    exit 0
}
trap cleanup SIGINT SIGTERM EXIT

echo "🚀 Starting OpenShorts Local Video Clipper..."

# 1. Activate Python virtual environment and start Backend
echo "🐍 Activating virtual environment..."
VENV_PATH="/d/ml_projects/ml_venv/Scripts/activate"
VENV_PATH_ALT="D:/ml_projects/ml_venv/scripts/activate"

if [ -f "$VENV_PATH" ]; then
    source "$VENV_PATH"
elif [ -f "$VENV_PATH_ALT" ]; then
    source "$VENV_PATH_ALT"
else
    echo "⚠️  Warning: Could not find virtual environment activation script."
    echo "Attempting to run using system python..."
fi

echo "🎬 Starting Backend API server on port 8000..."
# Start backend in background
python -m uvicorn app:app --host 0.0.0.0 --port 8000 &

# 2. Start Frontend Dashboard
echo "📦 Starting Frontend Dashboard..."
cd dashboard || { echo "❌ Failed to change directory to dashboard"; exit 1; }

# Install frontend packages if missing
if [ ! -d "node_modules" ]; then
    echo "Installing frontend packages..."
    npm install
fi

# Start frontend in background
npm run dev &

echo "✨ OpenShorts is running!"
echo "   - Backend API: http://localhost:8000"
echo "   - Dashboard UI: http://localhost:5173"
echo "Press Ctrl+C to stop."

# Wait for background processes
wait
