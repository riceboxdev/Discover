# Setup & Installation Guide

## Prerequisites

- Node.js 18+
- Swift 5.7+
- Xcode 14+
- Python 3.8+ (for seed scripts)
- Firebase CLI
- MongoDB Atlas account
- OpenAI API key (optional for embeddings)
- Google Cloud project with Firebase enabled

## Step 1: Firebase Project Setup

### 1.1 Create/Access Firebase Project

```bash
# Install Firebase CLI if not already installed
npm install -g firebase-tools

# Login to Firebase
firebase login

# List your projects
firebase projects:list

# Select or create a project
firebase use --add
```

### 1.2 Enable Required Services

In Firebase Console:
1. Go to **Authentication** → Sign-in methods
2. Enable **Google** provider
3. Go to **Storage** → Create storage bucket (default settings)
4. Go to **Firestore** → Create database (production mode, default location)

### 1.3 Get Firebase Config

In Firebase Console → Project Settings → Download `GoogleService-Info.plist`

Place it in: `ios-app/DiscoverApp/GoogleService-Info.plist`

Also note your Firebase config values for dashboard `.env.local`:
```
VITE_FIREBASE_API_KEY=...
VITE_FIREBASE_AUTH_DOMAIN=...
VITE_FIREBASE_PROJECT_ID=...
VITE_FIREBASE_STORAGE_BUCKET=...
VITE_FIREBASE_MESSAGING_SENDER_ID=...
VITE_FIREBASE_APP_ID=...
```

## Step 2: MongoDB Atlas Setup

### 2.1 Create Cluster

1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create a new project named "Discover"
3. Create a cluster (free tier available)
4. Set up a database user with strong password
5. Add IP whitelist (or allow 0.0.0.0/0 for development)

### 2.2 Create Database & Collections

```bash
# Connect to your cluster in MongoDB Atlas UI
# Create database: discover

# Create collections:
# - pins
# - boards
# - users
# - engagements
# - search_guides
```

### 2.3 Get Connection String

Copy your MongoDB connection string from Atlas:
```
mongodb+srv://username:password@cluster.mongodb.net/discover?retryWrites=true&w=majority
```

## Step 3: Backend Setup (Firebase Functions)

### 3.1 Install Dependencies

```bash
cd functions
npm install
```

### 3.2 Configure Environment Variables

Copy the template and fill in your values:

```bash
cp .env.example .env.local
```

Edit `functions/.env.local`:
```
FIREBASE_PROJECT_ID=your-project-id
MONGODB_URI=mongodb+srv://...
MONGODB_DB_NAME=discover
OPENAI_API_KEY=sk-...
NODE_ENV=production
```

### 3.3 Deploy Functions

```bash
# From project root
firebase deploy --only functions
```

This will deploy:
- `processContent` (storage trigger)
- `getRecommendations` (HTTP endpoint)
- `search` (HTTP endpoint)

Note the function URLs from the output:
```
Function URL (getRecommendations(us-central1)): https://...
Function URL (search(us-central1)): https://...
```

## Step 4: Dashboard Setup

### 4.1 Install Dependencies

```bash
cd dashboard
npm install
```

### 4.2 Configure Environment

```bash
cp .env.example .env.local
```

Edit `dashboard/.env.local`:
```
VITE_FIREBASE_API_KEY=...
VITE_FIREBASE_PROJECT_ID=...
VITE_API_URL=https://us-central1-your-project-id.cloudfunctions.net
```

### 4.3 Run Development Server

```bash
npm run dev
```

Dashboard will open at http://localhost:5173

### 4.4 Deploy Dashboard (Optional)

```bash
# Build
npm run build

# Deploy to Firebase Hosting
firebase deploy --only hosting:dashboard
```

## Step 5: iOS App Setup

### 5.1 Install CocoaPods Dependencies

```bash
cd ios-app
pod install
```

### 5.2 Add GoogleService-Info.plist

1. Download from Firebase Console
2. Drag into Xcode project root
3. Ensure it's added to DiscoverApp target

### 5.3 Configure Signing

In Xcode:
1. Select **DiscoverApp** target
2. **Signing & Capabilities**
3. Select your team
4. Change Bundle ID if needed (should match Firebase project)

### 5.4 Open and Run

```bash
open DiscoverApp.xcworkspace
```

Select a simulator and press **Cmd+R** to build and run.

## Step 6: Test the System

### 6.1 Login to iOS App

1. Tap "Sign in with Google"
2. Use a test Google account
3. Authorize the app

### 6.2 Login to Dashboard

1. Open http://localhost:5173
2. Tap "Sign in with Google"
3. Use admin account (with admin claim in Firebase)

### 6.3 Upload Test Content

```bash
# Run seed script to populate MongoDB with sample pins
cd functions
python seed.py
```

(Script will be created in the next section)

## Step 7: Verify Integration

### Check Functions Logs

```bash
firebase functions:log
```

### Test API Endpoints

```bash
# Test getRecommendations
curl -X POST \
  https://us-central1-your-project-id.cloudfunctions.net/getRecommendations \
  -H "Content-Type: application/json" \
  -d '{"userId":"test-user","limit":10}'

# Test search
curl -X POST \
  https://us-central1-your-project-id.cloudfunctions.net/search \
  -H "Content-Type: application/json" \
  -d '{"query":"nature"}'
```

### Verify MongoDB Data

In MongoDB Atlas UI:
1. Go to **Collections**
2. View documents in `pins` collection
3. Check that embeddings are stored

## Troubleshooting

### Firebase Functions Won't Deploy
- Check Node.js version (must be 18+)
- Ensure all environment variables are set
- Run `firebase deploy --only functions --debug` for verbose output

### iOS App Can't Sign In
- Verify GoogleService-Info.plist is in correct location
- Check bundle ID matches Firebase project
- Ensure Google provider is enabled in Firebase Auth

### No Embeddings Generated
- Check OpenAI API key is valid
- Verify functions can access OPENAI_API_KEY in runtime
- Check Firebase Functions logs for errors

### MongoDB Connection Failed
- Verify connection string in .env.local
- Check IP whitelist in MongoDB Atlas
- Ensure `discover` database exists

## Next Steps

1. Run seed script to populate test data
2. Test feed loading in iOS app
3. Test search with guided suggestions
4. Implement image upload functionality
5. Set up CI/CD pipeline

See `docs/deployment.md` for production deployment instructions.
