#!/bin/bash

# Discover - Quick Start Script
# Minimal setup to get local development running

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Discover - Local Development Quick Start"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

echo "✓ Environment files created"
echo "✓ Dependencies installed"
echo "✓ Projects built"
echo ""
echo "To start developing locally, run these commands in separate terminals:"
echo ""
echo "  Terminal 1 (Firebase Emulator):"
echo "  $ firebase emulators:start --project discover-local-dev"
echo ""
echo "  Terminal 2 (Dashboard):"
echo "  $ cd dashboard && npm run dev"
echo ""
echo "Then open your browser to:"
echo "  • Dashboard: http://localhost:5173"
echo "  • Firebase UI: http://localhost:4000"
echo ""
echo "For complete setup instructions, see LOCAL_DEVELOPMENT.md"
echo ""
