# Local Development Setup Guide

This guide walks you through setting up a fully functioning local instance of Discover for testing and preview purposes.

## ✅ What's Already Done

The following has been automatically set up:

- ✓ Node.js dependencies installed (`functions/` and `dashboard/`)
- ✓ Environment files created (`.env.local` in both directories)
- ✓ TypeScript compiled (`functions/src/` → `functions/lib/`)
- ✓ Dashboard built (`dashboard/src/` → `dashboard/dist/`)
- ✓ Firebase CLI installed globally

## 🚀 Quick Start (Option 1: With Firebase Emulator)

### 1. Start Firebase Emulator

```bash
firebase emulators:start --project discover-local-dev
```

This starts:
- **Firestore Emulator** (port 8080)
- **Firebase Auth Emulator** (port 9099)
- **Storage Emulator** (port 9199)
- **Functions Emulator** (port 5001)

The emulator UI will be available at `http://localhost:4000`

### 2. Start Dashboard (Dev Server)

In a new terminal:

```bash
cd dashboard
npm run dev
```

The dashboard will be available at `http://localhost:5173`

### 3. Access the Local Instance

- **Dashboard**: http://localhost:5173
- **Firebase Emulator UI**: http://localhost:4000
- **API Endpoints**: http://localhost:5001/discover-local-dev/us-central1

## 🏗️ Setup Options

### Option A: Firebase Emulator Only (Recommended for Testing)

**Best for**: Testing UI, authentication flow, and local development

1. Start Firebase emulator (see Step 1 above)
2. Start dashboard dev server (see Step 2 above)
3. The dashboard uses emulated Firebase services

**Limitations**: No MongoDB integration, no real embeddings

### Option B: Firebase Emulator + MongoDB

**Best for**: Full stack testing with database

1. **Start MongoDB**:
   ```bash
   # Local MongoDB
   mongod --dbpath /path/to/data
   
   # OR use MongoDB Atlas (update MONGODB_URI in functions/.env.local)
   ```

2. **Update environment**:
   Edit `functions/.env.local`:
   ```
   MONGODB_URI=mongodb://localhost:27017/discover
   MONGODB_DB_NAME=discover
   ```

3. **Start services**:
   ```bash
   # Terminal 1: Firebase Emulator
   firebase emulators:start --project discover-local-dev
   
   # Terminal 2: Dashboard
   cd dashboard && npm run dev
   ```

### Option C: Production Preview Mode

**Best for**: Testing the built dashboard in preview mode

```bash
# Terminal 1: Firebase Emulator
firebase emulators:start --project discover-local-dev

# Terminal 2: Dashboard Preview Server
cd dashboard && npm run preview
```

The dashboard will be available at http://localhost:4173

## 📝 Environment Configuration

### Dashboard (`dashboard/.env.local`)

```dotenv
# Firebase Configuration
VITE_FIREBASE_API_KEY=AIzaSyDummyKeyForLocalDevelopment123456
VITE_FIREBASE_PROJECT_ID=discover-local-dev
# ... other Firebase config

# Enable Firebase Emulator
VITE_USE_FIREBASE_EMULATOR=true
VITE_FIREBASE_EMULATOR_AUTH_HOST=localhost:9099
VITE_FIREBASE_EMULATOR_FIRESTORE_HOST=localhost:8080

# Local API URL (Firebase Functions Emulator)
VITE_API_URL=http://localhost:5001/discover-local-dev/us-central1
```

### Functions (`functions/.env.local`)

```dotenv
# MongoDB Configuration
MONGODB_URI=mongodb://localhost:27017/discover
MONGODB_DB_NAME=discover

# Firebase Configuration
FIREBASE_PROJECT_ID=discover-local-dev
FIREBASE_STORAGE_BUCKET=discover-local-dev.appspot.com

# OpenAI (optional for local testing)
OPENAI_API_KEY=sk-test-key

# Environment
NODE_ENV=development
```

## 🛠️ Available Commands

### Dashboard

```bash
cd dashboard

# Start dev server (with hot reload)
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Run TypeScript type checking
npm run type-check

# Run linter
npm run lint
```

### Functions

```bash
cd functions

# Build TypeScript
npm run build

# Start Firebase Functions emulator
npm run serve

# View Firebase function logs (requires deployed functions)
npm run logs

# Run tests
npm run test
```

### Root Level

```bash
# Run setup and check all prerequisites
bash local-setup.sh
```

## 🔌 API Endpoints

When using the Firebase Functions emulator, API endpoints are available at:

```
http://localhost:5001/discover-local-dev/us-central1/functionName
```

### Available Functions

- **`getRecommendations`** - Get personalized recommendations
  ```bash
  curl -X POST http://localhost:5001/discover-local-dev/us-central1/getRecommendations \
    -H "Content-Type: application/json" \
    -d '{"userId": "test-user", "limit": 20}'
  ```

- **`search`** - Search with guided suggestions
  ```bash
  curl -X POST http://localhost:5001/discover-local-dev/us-central1/search \
    -H "Content-Type: application/json" \
    -d '{"query": "apartment decor"}'
  ```

## 🗄️ Database Setup

### Using Firebase Firestore Emulator (No Setup Required)

The Firebase emulator includes Firestore automatically. Data persists in `.firebase/logs/` directory.

### Using MongoDB Locally

1. **Install MongoDB** (if not already installed)
   ```bash
   # macOS
   brew install mongodb-community
   brew services start mongodb-community
   
   # Ubuntu/Linux
   sudo apt-get install mongodb
   sudo systemctl start mongodb
   ```

2. **Create database**:
   ```bash
   mongosh discover
   
   # Create collections
   db.createCollection("pins")
   db.createCollection("boards")
   db.createCollection("users")
   db.createCollection("engagements")
   ```

3. **Seed sample data** (optional):
   ```bash
   cd functions
   python seed.py
   ```

### Using MongoDB Atlas (Cloud)

1. Create a cluster at [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Get your connection string
3. Update `functions/.env.local`:
   ```
   MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/discover
   ```

## 🐛 Troubleshooting

### Firebase Emulator won't start

```bash
# Check if ports are in use
lsof -i :5001    # Functions
lsof -i :8080    # Firestore
lsof -i :9099    # Auth
lsof -i :9199    # Storage

# Kill process using a port (example: port 5001)
kill -9 $(lsof -t -i:5001)

# Clear emulator data
rm -rf .firebase/
```

### Dashboard dev server won't start

```bash
# Check Node version (requires 18+)
node --version

# Clear node_modules and reinstall
cd dashboard
rm -rf node_modules
npm install
npm run dev
```

### Functions build fails

```bash
# Rebuild TypeScript
cd functions
npm run build

# Check for errors
npm run lint
```

### CORS errors when testing API

Make sure the Firebase Functions emulator is running and the `VITE_API_URL` in `dashboard/.env.local` points to the correct emulator port (usually `http://localhost:5001`).

## 📊 Dashboard Features Available Locally

- ✅ **Authentication** - Firebase Auth emulator
- ✅ **Login/Logout** - Test Google Sign-In flow
- ✅ **Dashboard View** - Overview and stats
- ✅ **Content Management** - Upload and manage pins
- ✅ **User Management** - Manage users
- ✅ **Analytics** - View engagement metrics
- ⚠️ **Vector Search** - Requires MongoDB + OpenAI (optional)
- ⚠️ **Real-time sync** - Firestore emulator (no persistence between restarts)

## 🔐 Test Credentials

When using Firebase Auth emulator, you can:

1. Sign up with any email/password
2. Use test users created in the Firebase Emulator UI

No real Google Sign-In required for local testing.

## 📚 Additional Resources

- **Architecture**: See `docs/architecture.md`
- **API Reference**: See `docs/api-reference.md`
- **Deployment**: See `docs/deployment.md`
- **Contributing**: See `docs/contributing.md`

## ✨ Next Steps

1. **Start Firebase Emulator**: `firebase emulators:start --project discover-local-dev`
2. **Start Dashboard**: `cd dashboard && npm run dev`
3. **Access Dashboard**: Open http://localhost:5173
4. **Test Authentication**: Sign up with test credentials
5. **Explore Features**: Test content management, user management, and analytics

---

**Need Help?** Check the Firebase Emulator UI at http://localhost:4000 for real-time logs and data inspection.
