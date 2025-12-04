.PHONY: help install build dev serve preview clean logs

help:
	@echo "Discover Local Development - Available Commands"
	@echo ""
	@echo "Setup & Installation:"
	@echo "  make install          Install all dependencies"
	@echo "  make build            Build dashboard and functions"
	@echo ""
	@echo "Development:"
	@echo "  make dev              Start Firebase emulator + dashboard dev server"
	@echo "  make serve            Start Firebase emulator only"
	@echo "  make dashboard        Start dashboard dev server only"
	@echo "  make preview          Start production preview (built dashboard)"
	@echo ""
	@echo "Utilities:"
	@echo "  make logs             Show Firebase function logs"
	@echo "  make clean            Clean build artifacts and node_modules"
	@echo "  make rebuild          Clean and rebuild everything"
	@echo ""
	@echo "URLs after starting:"
	@echo "  Dashboard:            http://localhost:5173"
	@echo "  Firebase Emulator UI: http://localhost:4000"
	@echo "  API Endpoints:        http://localhost:5001"
	@echo ""

install:
	@echo "Installing dependencies..."
	@cd functions && npm install
	@cd ../dashboard && npm install
	@echo "✓ Dependencies installed"

build: install
	@echo "Building functions..."
	@cd functions && npm run build
	@echo "Building dashboard..."
	@cd dashboard && npm run build
	@echo "✓ Build complete"

dev: build
	@echo "Starting Firebase emulator + dashboard..."
	@echo ""
	@echo "This will start in the background. Use Ctrl+C to stop."
	@echo ""
	@firebase emulators:start --project discover-local-dev & \
	sleep 5 && \
	cd dashboard && npm run dev

serve: build
	@echo "Starting Firebase emulator..."
	@firebase emulators:start --project discover-local-dev

dashboard: build
	@echo "Starting dashboard dev server..."
	@cd dashboard && npm run dev

preview: build
	@echo "Starting dashboard preview (production build)..."
	@cd dashboard && npm run preview

logs:
	@firebase functions:log

clean:
	@echo "Cleaning build artifacts..."
	@rm -rf functions/lib
	@rm -rf dashboard/dist
	@echo "Cleaning node_modules..."
	@rm -rf functions/node_modules
	@rm -rf dashboard/node_modules
	@echo "✓ Clean complete"

rebuild: clean build
	@echo "✓ Rebuild complete"

.DEFAULT_GOAL := help
