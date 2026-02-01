#!/bin/bash

# Sofinco-DHEater Quick Install Script
# Author: Sofinco (@levouinse)
# Repository: https://github.com/levouinse/sofinco-dheater

set -e

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║      Sofinco-DHEater Installation Script                     ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    echo "⚠️  Warning: Running as root. Consider running as normal user."
fi

# Check Python
echo "[1/5] Checking Python..."
if ! command -v python3 &> /dev/null; then
    echo "❌ Error: Python 3 is not installed. Please install Python 3.6 or higher."
    exit 1
fi
PYTHON_VERSION=$(python3 --version | cut -d' ' -f2 | cut -d'.' -f1,2)
echo "✓ Found Python $PYTHON_VERSION"

# Check Go
echo "[2/5] Checking Go..."
if ! command -v go &> /dev/null; then
    echo "❌ Error: Go is not installed. Please install Go 1.13 or higher."
    exit 1
fi
GO_VERSION=$(go version | cut -d' ' -f3)
echo "✓ Found $GO_VERSION"

# Check pip
echo "[3/5] Checking pip..."
if ! command -v pip3 &> /dev/null; then
    echo "❌ Error: pip3 is not installed. Please install pip3."
    exit 1
fi
echo "✓ Found pip3"

# Install DHEater
echo "[4/5] Installing DHEater..."
cd dheater
pip3 install -r requirements.txt
pip3 install .
cd ..
echo "✓ DHEater installed successfully!"

# Build HTTP Flood
echo "[5/5] Building HTTP Flood..."
cd golang-httpflood
go build httpflood.go
cd ..
echo "✓ HTTP Flood built successfully!"

# Set ulimit for Linux
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo ""
    echo "Setting file descriptor limit..."
    ulimit -n 999999 2>/dev/null || echo "⚠️  Warning: Could not set ulimit. Run 'ulimit -n 999999' manually."
fi

echo ""
echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║              Installation Complete!                           ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""
echo "Usage:"
echo "  DHEater:     dheat --help"
echo "  HTTP Flood:  ./golang-httpflood/httpflood"
echo "  Interactive: ./sofinco-dheater.sh"
echo ""
echo "For detailed usage, see INSTALLATION.md"
echo ""

