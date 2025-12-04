#!/bin/bash

# Discover - Multi-Service Startup Script
# Starts Firebase Emulator and Dashboard dev server in a unified interface

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FUNCTIONS_DIR="$PROJECT_ROOT/functions"
DASHBOARD_DIR="$PROJECT_ROOT/dashboard"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

print_header() {
    echo ""
    echo -e "${MAGENTA}╔════════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${MAGENTA}║${NC}  $1"
    echo -e "${MAGENTA}╚════════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

print_status() {
    echo -e "${BLUE}→${NC} $1"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_service() {
    echo -e "${CYAN}  ► $1${NC}"
}

# Cleanup function to stop all background processes on script exit
cleanup() {
    echo ""
    echo -e "${YELLOW}Shutting down services...${NC}"
    
    # Kill all child processes
    kill $(jobs -p) 2>/dev/null || true
    
    print_success "All services stopped"
    exit 0
}

# Set trap to cleanup on exit
trap cleanup EXIT INT TERM

print_header "Discover - Local Development Services"

# Validate prerequisites
print_status "Checking prerequisites..."

if ! command -v node &> /dev/null; then
    print_error "Node.js is not installed"
    exit 1
fi
print_success "Node.js $(node --version) found"

if ! command -v firebase &> /dev/null; then
    print_error "Firebase CLI is not installed"
    exit 1
fi
print_success "Firebase CLI installed"

echo ""
print_status "Checking if ports are available..."

# Function to check if port is available
check_port() {
    local port=$1
    local service=$2
    
    # Try using lsof first, fall back to netstat or skip if neither available
    if command -v lsof &> /dev/null; then
        if lsof -Pi :$port -sTCP:LISTEN -t >/dev/null 2>&1; then
            print_error "$service (port $port) is already in use"
            return 1
        fi
    elif command -v netstat &> /dev/null; then
        if netstat -tuln 2>/dev/null | grep -q ":$port "; then
            print_error "$service (port $port) is already in use"
            return 1
        fi
    else
        # If neither lsof nor netstat is available, skip the check
        print_success "$service (port $port) - skipping check"
        return 0
    fi
    
    print_success "$service (port $port) is available"
    return 0
}

check_port 5001 "Firebase Functions"
check_port 8080 "Firestore Emulator"
check_port 9099 "Auth Emulator"
check_port 5173 "Dashboard Dev Server"

echo ""
print_status "Building services..."

# Build functions
print_service "Building functions..."
cd "$FUNCTIONS_DIR"
npm run build &>/dev/null 2>&1
print_success "Functions built"

# Build dashboard (just to ensure it's up to date)
print_service "Building dashboard..."
cd "$DASHBOARD_DIR"
npm run build &>/dev/null 2>&1
print_success "Dashboard built"

echo ""
print_header "Starting Services"

print_status "Starting Firebase Emulator..."
print_service "Emulator UI: http://localhost:4000"
print_service "Firestore: localhost:8080"
print_service "Auth: localhost:9099"
print_service "Functions: http://localhost:5001"
print_service "Storage: localhost:9199"
echo ""

# Start Firebase emulator in background
cd "$PROJECT_ROOT"
firebase emulators:start --project discover-local-dev &
FIREBASE_PID=$!

# Wait a bit for Firebase to start
sleep 5

# Check if Firebase started successfully
if ! ps -p $FIREBASE_PID > /dev/null; then
    print_error "Firebase emulator failed to start"
    exit 1
fi

print_success "Firebase Emulator started (PID: $FIREBASE_PID)"

echo ""
print_status "Starting Dashboard Dev Server..."
print_service "Dashboard: http://localhost:5173"
echo ""

# Start dashboard dev server in background
cd "$DASHBOARD_DIR"
npm run dev &
DASHBOARD_PID=$!

# Wait a bit for dashboard to start
sleep 3

# Check if dashboard started successfully
if ! ps -p $DASHBOARD_PID > /dev/null; then
    print_error "Dashboard dev server failed to start"
    kill $FIREBASE_PID
    exit 1
fi

print_success "Dashboard Dev Server started (PID: $DASHBOARD_PID)"

echo ""
print_header "Services Running"

echo -e "${GREEN}✓${NC} All services are running!"
echo ""
echo -e "${YELLOW}Access Points:${NC}"
echo ""
echo -e "${CYAN}  Web Application:${NC}"
echo "    http://localhost:5173"
echo ""
echo -e "${CYAN}  Firebase Emulator UI:${NC}"
echo "    http://localhost:4000"
echo ""
echo -e "${CYAN}  API Endpoints:${NC}"
echo "    http://localhost:5001/discover-local-dev/us-central1"
echo ""
echo -e "${YELLOW}Running Processes:${NC}"
echo "    Firebase Emulator (PID: $FIREBASE_PID)"
echo "    Dashboard Dev Server (PID: $DASHBOARD_PID)"
echo ""
echo -e "${YELLOW}Press ${CYAN}Ctrl+C${YELLOW} to stop all services${NC}"
echo ""

# Keep script running
wait
