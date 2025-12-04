# Local Instance Setup - Complete ✓

Your fully functioning local instance of Discover is now ready for testing and preview!

## 📋 What Was Completed

### ✅ Automatic Setup
- **Environment Files Created**
  - `functions/.env.local` - Firebase Functions configuration with development defaults
  - `dashboard/.env.local` - Vue Dashboard configuration with Firebase Emulator settings
  
- **Dependencies Installed**
  - Firebase Functions: 686 packages
  - Vue Dashboard: 245 packages
  - Firebase CLI: Installed globally

- **Projects Built**
  - Firebase Functions: TypeScript compiled (→ `lib/`)
  - Vue Dashboard: Production build created (→ `dist/`)

- **Infrastructure Ready**
  - Firebase Emulator suite (Firestore, Auth, Storage, Functions)
  - Vite dev server for hot-reload development
  - Production preview server for testing builds

## 🚀 How to Start

### **Option 1: Quick Start (Recommended)**

**Terminal 1 - Firebase Emulator:**
```bash
firebase emulators:start --project discover-local-dev
```

**Terminal 2 - Dashboard Dev Server:**
```bash
cd dashboard
npm run dev
```

Then open your browser:
- **Dashboard**: http://localhost:5173
- **Firebase Emulator UI**: http://localhost:4000

### **Option 2: Unified Startup (Everything in One Window)**

```bash
bash start-local-dev.sh
```

This starts both Firebase Emulator and Dashboard automatically.

### **Option 3: Production Preview Mode**

```bash
# Terminal 1
firebase emulators:start --project discover-local-dev

# Terminal 2
cd dashboard
npm run preview
```

Visit http://localhost:4173

## 📍 Service Locations

| Service | URL | Purpose |
|---------|-----|---------|
| **Dashboard** | http://localhost:5173 | Vue admin interface |
| **Firebase Emulator UI** | http://localhost:4000 | Firestore/Auth data inspection |
| **Functions API** | http://localhost:5001 | Cloud Functions endpoints |
| **Firestore** | localhost:8080 | Database emulator |
| **Auth** | localhost:9099 | Authentication emulator |
| **Storage** | localhost:9199 | File storage emulator |

## 🎯 Available Commands

### **Dashboard**
```bash
cd dashboard

npm run dev       # Start dev server with hot reload
npm run build     # Build for production
npm run preview   # Preview production build
npm run lint      # Run linter
npm run type-check # TypeScript checking
```

### **Firebase Functions**
```bash
cd functions

npm run build     # Compile TypeScript
npm run serve     # Start emulator (same as firebase emulators:start)
npm run test      # Run test suite
npm run lint      # Run linter
```

### **Root Level**
```bash
bash local-setup.sh        # Verify setup and dependencies
bash start-quick.sh        # Show quick start instructions
bash start-local-dev.sh    # Start all services unified
```

## 📚 Documentation

- **[LOCAL_DEVELOPMENT.md](./LOCAL_DEVELOPMENT.md)** - Comprehensive development guide
  - Setup options (Firebase only, with MongoDB, production preview)
  - Environment configuration details
  - Database setup (Firebase Firestore, MongoDB local, MongoDB Atlas)
  - API endpoints and examples
  - Troubleshooting guide

- **[docs/architecture.md](./docs/architecture.md)** - System architecture
- **[docs/api-reference.md](./docs/api-reference.md)** - API documentation
- **[QUICK_REFERENCE.md](./QUICK_REFERENCE.md)** - Command cheat sheet

## 🔧 Configuration Files

### Environment Files (Auto-created)

**functions/.env.local** - Backend configuration
```dotenv
FIREBASE_PROJECT_ID=discover-local-dev
MONGODB_URI=mongodb://localhost:27017/discover
OPENAI_API_KEY=sk-test-key-for-local-development
NODE_ENV=development
```

**dashboard/.env.local** - Frontend configuration
```dotenv
VITE_FIREBASE_PROJECT_ID=discover-local-dev
VITE_USE_FIREBASE_EMULATOR=true
VITE_API_URL=http://localhost:5001/discover-local-dev/us-central1
```

### Build Configuration

- **Vite**: `dashboard/vite.config.ts`
- **TypeScript**: `functions/tsconfig.json`, `dashboard/tsconfig.json`
- **Tailwind CSS**: `dashboard/tailwind.config.js`
- **Firebase**: `firebase.json`

## 🌟 Features Available Locally

### Dashboard Features
✅ User authentication (Firebase Auth emulator)
✅ Content management (create/edit/delete pins)
✅ User management (manage users)
✅ Analytics dashboard (view metrics)
✅ Real-time data sync (Firestore emulator)

### API Features
✅ Test Firebase Functions locally
✅ CORS enabled for local development
✅ Request logging and debugging

### Limitations (Emulator Only)
⚠️ No OpenAI embeddings (requires API key)
⚠️ No MongoDB Vector Search (requires Atlas)
⚠️ No persistent data (emulator data resets on restart)

## 🗄️ Database Options

### **Firebase Firestore (Default)**
- Auto-configured with emulator
- No setup required
- Data persists in `.firebase/logs/`

### **MongoDB Local**
```bash
# Install MongoDB
brew install mongodb-community  # macOS
# or: sudo apt-get install mongodb  # Ubuntu

# Start MongoDB
mongod --dbpath /path/to/data

# Update .env.local
MONGODB_URI=mongodb://localhost:27017/discover
```

### **MongoDB Atlas (Cloud)**
```bash
# Update .env.local with your connection string
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/discover
```

## 🔐 Authentication

For local testing:
- Use Firebase Auth emulator (no real credentials needed)
- Sign up with any email/password
- Create test users in Firebase Emulator UI (http://localhost:4000)

No Google Sign-In required for local testing.

## ✨ What's Next?

1. **Start Firebase Emulator**
   ```bash
   firebase emulators:start --project discover-local-dev
   ```

2. **Start Dashboard**
   ```bash
   cd dashboard && npm run dev
   ```

3. **Access Dashboard**
   Open http://localhost:5173 in your browser

4. **Test Authentication**
   Sign up with test credentials in the emulator

5. **Explore Features**
   - View dashboard overview
   - Manage content
   - Create users
   - View analytics

## 🐛 Quick Troubleshooting

**Firebase won't start?**
```bash
# Kill existing processes on ports
kill -9 $(lsof -t -i:5001)
kill -9 $(lsof -t -i:8080)

# Clear emulator data
rm -rf .firebase/
```

**Dashboard dev server won't start?**
```bash
cd dashboard
rm -rf node_modules
npm install
npm run dev
```

**See more troubleshooting tips in [LOCAL_DEVELOPMENT.md](./LOCAL_DEVELOPMENT.md)**

## 📞 Support

- **Setup Issues**: Check [LOCAL_DEVELOPMENT.md](./LOCAL_DEVELOPMENT.md) troubleshooting section
- **Architecture Questions**: See [docs/architecture.md](./docs/architecture.md)
- **API Questions**: See [docs/api-reference.md](./docs/api-reference.md)
- **Contributing**: See [docs/contributing.md](./docs/contributing.md)

---

**Status**: ✅ Ready for development

Your local instance is fully configured and ready to use. Start the services and begin testing!
