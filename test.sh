#!/bin/bash

# Sofinco-DHEater Test Script
# Author: Sofinco (@levouinse)
# Repository: https://github.com/levouinse/sofinco-dheater

set -e

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║          Sofinco-DHEater Test Suite                          ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
FAILED=0

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
    FAILED=1
}

print_info() {
    echo -e "${YELLOW}ℹ${NC} $1"
}

# Test 1: Check Python
echo "[1/10] Checking Python..."
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version)
    print_success "Python found: $PYTHON_VERSION"
else
    print_error "Python 3 not found"
fi

# Test 2: Check Go
echo "[2/10] Checking Go..."
if command -v go &> /dev/null; then
    GO_VERSION=$(go version)
    print_success "Go found: $GO_VERSION"
else
    print_error "Go not found"
fi

# Test 3: Check pip
echo "[3/10] Checking pip..."
if command -v pip3 &> /dev/null; then
    print_success "pip3 found"
else
    print_error "pip3 not found"
fi

# Test 4: Check DHEater
echo "[4/10] Checking DHEater installation..."
if command -v dheat &> /dev/null; then
    print_success "DHEater installed"
else
    print_error "DHEater not installed (run ./install.sh)"
fi

# Test 5: Check HTTP Flood
echo "[5/10] Checking HTTP Flood build..."
if [ -f "$SCRIPT_DIR/golang-httpflood/httpflood" ]; then
    print_success "HTTP Flood built"
else
    print_error "HTTP Flood not built (run ./install.sh)"
fi

# Test 6: Check dependencies
echo "[6/10] Checking DHEater dependencies..."
cd "$SCRIPT_DIR/dheater"
if pip3 show cryptolyzer &> /dev/null; then
    print_success "CryptoLyzer installed"
else
    print_error "CryptoLyzer not installed"
fi

# Test 7: Check data files
echo "[7/10] Checking DH parameter files..."
DATA_FILES=$(ls "$SCRIPT_DIR/dheater/data/"*.pem 2>/dev/null | wc -l)
if [ "$DATA_FILES" -gt 0 ]; then
    print_success "Found $DATA_FILES DH parameter files"
else
    print_error "No DH parameter files found"
fi

# Test 8: Check fail2ban configs
echo "[8/10] Checking fail2ban configs..."
FAIL2BAN_FILES=$(ls "$SCRIPT_DIR/dheater/fail2ban/"*.conf 2>/dev/null | wc -l)
if [ "$FAIL2BAN_FILES" -gt 0 ]; then
    print_success "Found $FAIL2BAN_FILES fail2ban config files"
else
    print_error "No fail2ban config files found"
fi

# Test 9: Test DHEater help
echo "[9/10] Testing DHEater help..."
if command -v dheat &> /dev/null; then
    if dheat --help &> /dev/null; then
        print_success "DHEater help works"
    else
        print_error "DHEater help failed"
    fi
else
    print_info "Skipping (DHEater not installed)"
fi

# Test 10: Test HTTP Flood
echo "[10/10] Testing HTTP Flood syntax..."
if [ -f "$SCRIPT_DIR/golang-httpflood/httpflood" ]; then
    if "$SCRIPT_DIR/golang-httpflood/httpflood" 2>&1 | grep -q "Usage"; then
        print_success "HTTP Flood syntax check passed"
    else
        print_error "HTTP Flood syntax check failed"
    fi
else
    print_info "Skipping (HTTP Flood not built)"
fi

echo ""
echo "╔═══════════════════════════════════════════════════════════════╗"
if [ $FAILED -eq 0 ]; then
    echo "║              All tests passed! ✓                              ║"
    echo "╚═══════════════════════════════════════════════════════════════╝"
    exit 0
else
    echo "║              Some tests failed! ✗                             ║"
    echo "╚═══════════════════════════════════════════════════════════════╝"
    echo ""
    echo "To fix issues, try:"
    echo "  ./install.sh"
    exit 1
fi

