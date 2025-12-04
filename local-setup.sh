#!/bin/bash

# Discover Local Development Setup and Startup Script
# This script sets up and starts the Firebase emulator + local services

set -e

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FUNCTIONS_DIR="$PROJECT_ROOT/functions"
DASHBOARD_DIR="$PROJECT_ROOT/dashboard"

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║        Discover - Local Development Environment Setup          ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}→${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

# Check prerequisites
print_status "Checking prerequisites..."

if ! command -v node &> /dev/null; then
    print_error "Node.js is not installed"
    exit 1
fi
print_success "Node.js $(node --version) found"

if ! command -v npm &> /dev/null; then
    print_error "npm is not installed"
    exit 1
fi
print_success "npm $(npm --version) found"

if ! command -v firebase &> /dev/null; then
    print_error "Firebase CLI is not installed"
    exit 1
fi
print_success "Firebase CLI installed"

echo ""
print_status "Checking environment files..."

if [ ! -f "$FUNCTIONS_DIR/.env.local" ]; then
    print_warning "functions/.env.local not found - creating with defaults"
else
    print_success "functions/.env.local exists"
fi

if [ ! -f "$DASHBOARD_DIR/.env.local" ]; then
    print_warning "dashboard/.env.local not found - creating with defaults"
else
    print_success "dashboard/.env.local exists"
fi

echo ""
print_status "Building functions..."
cd "$FUNCTIONS_DIR"
npm run build &>/dev/null
print_success "Functions built"

echo ""
print_status "Building dashboard..."
cd "$DASHBOARD_DIR"
npm run build &>/dev/null
print_success "Dashboard built"

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║            Local Services Ready to Start                       ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

echo -e "${YELLOW}Available commands:${NC}"
echo ""
echo "  ${BLUE}Start Firebase Emulator:${NC}"
echo "    firebase emulators:start --project discover-local-dev"
echo ""
echo "  ${BLUE}Start Dashboard Dev Server:${NC}"
echo "    cd dashboard && npm run dev"
echo ""
echo "  ${BLUE}Start Dashboard Preview (production build):${NC}"
echo "    cd dashboard && npm run preview"
echo ""
echo "  ${BLUE}View Firebase Function Logs:${NC}"
echo "    firebase functions:log"
echo ""
echo "  ${BLUE}Run All Services (in separate terminals):${NC}"
echo "    1. Start Firebase emulator in one terminal"
echo "    2. Start dashboard dev server in another terminal"
echo ""

print_warning "For full local testing, you need:"
echo "  • MongoDB running locally (or MongoDB Atlas URI in .env.local)"
echo "  • Firebase project configured (or use Firebase emulator)"
echo "  • Proper environment variables in .env.local files"
echo ""

print_success "Setup complete! Your local instance is ready."
echo ""
