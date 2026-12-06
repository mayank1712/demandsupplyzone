#!/bin/bash
# Starts the Demand & Supply Zone Scanner at http://127.0.0.1:8000  (Mac version of start.bat)
# Double-click this file in Finder. Press Ctrl+C in the Terminal window to stop the server.
cd "$(dirname "$0")" || exit 1

if [ ! -x ".venv/bin/python" ]; then
    echo "First run: creating the Python environment..."
    PY=$(command -v python3.12 || command -v /opt/homebrew/bin/python3.12 || command -v python3)
    "$PY" -m venv .venv && .venv/bin/python -m pip install -r requirements.txt || {
        echo "Setup failed. Install Python 3.10+ with:  brew install python@3.12"
        read -r -p "Press Enter to close..."; exit 1; }
fi

if [ ! -f ".env" ]; then
    echo "No .env found - creating one from .env.example (DATA_PROVIDER=yahoo)."
    sed 's/^DATA_PROVIDER=dhan/DATA_PROVIDER=yahoo/' .env.example > .env
fi

# Open the browser a few seconds after the server starts
(sleep 3 && open http://127.0.0.1:8000) &

echo "Starting server at http://127.0.0.1:8000  (Ctrl+C to stop)"
.venv/bin/python -m uvicorn app.main:app --reload || {
    echo
    echo "Server stopped with an error. If it says the address is in use, the app is"
    echo "already running in another window - close that one first."
    read -r -p "Press Enter to close..."
}
