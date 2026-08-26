#!/bin/bash

echo "======================================"
echo "     Gitea Local Setup Script"
echo "======================================"

echo "[1/7] Checking required tools..."

if ! command -v git >/dev/null 2>&1; then
    echo "ERROR: Git is not installed."
    exit 1
fi

if ! command -v go >/dev/null 2>&1; then
    echo "ERROR: Go is not installed."
    exit 1
fi

echo "Git: $(git --version)"
echo "Go: $(go version)"

echo "Required tools are installed."

echo ""
echo "[2/7] Checking Gitea project directory..."

if [ ! -f "go.mod" ] || [ ! -f "Makefile" ]; then
    echo "ERROR: This is not the Gitea project directory."
    echo "Please run this script from the Gitea project folder."
    exit 1
fi

echo "Gitea project directory verified."

echo ""
echo "[STEP 3/7] Building Gitea from source..."

if ! go build -o gitea.exe .; then
    echo "ERROR: Gitea build failed."
    exit 1
fi

echo "Gitea build completed successfully."

echo ""
echo "[STEP 4/7] Verifying Gitea binary..."

if [ ! -f "gitea.exe" ]; then
    echo "ERROR: gitea.exe was not created."
    exit 1
fi

echo "Gitea binary created successfully."
echo ""
echo "[STEP 5/7] Checking port 3000..."

if netstat -ano | grep -q ":3000.*LISTENING"; then
    echo "ERROR: Port 3000 is already in use."
    exit 1
fi

echo "Port 3000 is available."
echo ""
echo "[STEP 6/7] Starting Gitea..."

./gitea.exe web > gitea.log 2>&1 &

GITEA_PID=$!

sleep 5

if ! kill -0 "$GITEA_PID" 2>/dev/null; then
    echo "ERROR: Gitea failed to start."
    echo "Check gitea.log for details."
    exit 1
fi

echo "Gitea started successfully."
echo ""
echo "[STEP 7/7] Gitea is ready!"
echo "======================================"
echo "Gitea URL: http://localhost:3000"
echo "======================================"