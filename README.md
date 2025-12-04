# Discover: Pinterest-Like Discovery Engine

A full-stack iOS + Vue dashboard application for building a visual discovery engine with Pinterest-like features: guided search, personalized recommendations, and content exploration.

## Tech Stack

- **Frontend (iOS)**: SwiftUI
- **Frontend (Web)**: Vue 3 + Vite + Reka UI + Tailwind CSS
- **Authentication**: Firebase Auth (Google Sign-In)
- **Backend**: Firebase Functions (Node.js/TypeScript)
- **Database**: MongoDB Atlas (primary) + Firestore (optional caching)
- **Vector Search**: MongoDB Atlas Vector Search
- **Media Storage**: Firebase Storage
- **CI/CD**: GitHub Actions

## Quick Start

### 1. Prerequisites
- Node.js 18+, Swift 5.7+, Xcode 14+
- Firebase CLI: `npm install -g firebase-tools`
- MongoDB Atlas account

### 2. Environment Setup
```bash
# Functions
cp functions/.env.example functions/.env.local
# Edit with your Firebase project ID, MongoDB URI, OpenAI API key

# Dashboard  
cp dashboard/.env.example dashboard/.env.local
# Edit with your Firebase credentials
```

### 3. Deploy Backend
```bash
cd functions
npm install
firebase deploy --only functions
```

### 4. Run Dashboard
```bash
cd dashboard
npm install
npm run dev
```

### 5. Run iOS App
```bash
cd ios-app
pod install
open DiscoverApp.xcworkspace
```

## Key Features

✅ **Authentication** – Google Sign-In via Firebase
✅ **iOS App** – SwiftUI with tab navigation (Feed, Search, Boards, Profile)
✅ **Admin Dashboard** – Vue 3 with content management
✅ **Content Pipeline** – Upload → Embedding → MongoDB
✅ **Vector Search** – Recommendations via similarity search
✅ **Guided Search** – Contextual filter suggestions
✅ **Boards** – User collections for organizing pins
✅ **User Profiles** – Track interests and engagement

## Documentation

- **[Architecture](docs/architecture.md)** – System design
- **[Setup](docs/setup.md)** – Installation guide
- **[API Reference](docs/api-reference.md)** – Endpoints
- **[Contributing](docs/contributing.md)** – Development guide
- **[Deployment](docs/deployment.md)** – Production setup
- **[Roadmap](docs/roadmap.md)** – Planned features

## Project Structure

```
discover/
├── ios-app/              # SwiftUI app
├── dashboard/            # Vue 3 admin panel
├── functions/            # Firebase Cloud Functions
├── infrastructure/       # Firebase & Terraform configs
├── docs/                 # Documentation
└── README.md
```

## License

MIT
