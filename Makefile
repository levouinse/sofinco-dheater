.PHONY: help install install-dev test clean build docker

help:
	@echo "Sofinco-DHEater Makefile Commands"
	@echo "=================================="
	@echo "install          - Install DHEater and build HTTP Flood"
	@echo "install-dev      - Install in development mode"
	@echo "test             - Run tests"
	@echo "clean            - Clean build artifacts"
	@echo "build            - Build all components"
	@echo "docker           - Build Docker image"
	@echo "run-dheater      - Run DHEater example"
	@echo "run-httpflood    - Run HTTP Flood example"

install:
	@echo "Installing DHEater..."
	cd dheater && pip3 install -r requirements.txt && pip3 install .
	@echo "Building HTTP Flood..."
	cd golang-httpflood && go build httpflood.go
	@echo "Installation complete!"

install-dev:
	@echo "Installing DHEater in development mode..."
	cd dheater && pip3 install -r requirements.txt && pip3 install -e .
	@echo "Building HTTP Flood..."
	cd golang-httpflood && go build httpflood.go
	@echo "Development installation complete!"

test:
	@echo "Running DHEater tests..."
	cd dheater && python3 -m pytest test/
	@echo "Tests complete!"

clean:
	@echo "Cleaning build artifacts..."
	cd dheater && rm -rf build/ dist/ *.egg-info __pycache__ .pytest_cache
	cd golang-httpflood && rm -f httpflood
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
	@echo "Clean complete!"

build:
	@echo "Building all components..."
	cd dheater && python3 setup.py build
	cd golang-httpflood && go build httpflood.go
	@echo "Build complete!"

docker:
	@echo "Building Docker image..."
	cd dheater && docker build -t sofinco-dheater:latest .
	@echo "Docker image built!"

run-dheater:
	@echo "Example: dheat --protocol tls --thread-num 10 tls://example.com:443"
	@echo "Run 'dheat --help' for more options"

run-httpflood:
	@echo "Example: ./golang-httpflood/httpflood https://example.com 1000 get 60 nil"
	@echo "Run './golang-httpflood/httpflood' for usage"
