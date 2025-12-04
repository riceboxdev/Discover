# Quick Reference Card

## Project Commands

```bash
# Setup
firebase login
firebase use --add

# Deploy Backend
cd functions && firebase deploy --only functions

# Run Dashboard Dev Server
cd dashboard && npm install && npm run dev

# Run iOS
cd ios-app && pod install && open DiscoverApp.xcworkspace

# Seed Data
cd functions && python seed.py

# View Function Logs
firebase functions:log
```

## File Locations

| Item | Path |
|------|------|
| iOS App | `ios-app/DiscoverApp/` |
| Dashboard | `dashboard/src/` |
| Functions | `functions/src/index.ts` |
| Firebase Config | `firebase.json` |
| Firestore Rules | `infrastructure/firestore-rules.txt` |
| Architecture Docs | `docs/architecture.md` |
| Setup Guide | `docs/setup.md` |
| API Docs | `docs/api-reference.md` |

## Environment Variables Needed

### functions/.env.local
```
FIREBASE_PROJECT_ID=your-project-id
MONGODB_URI=mongodb+srv://user:pass@cluster.mongodb.net/discover
MONGODB_DB_NAME=discover
OPENAI_API_KEY=sk-...
```

### dashboard/.env.local
```
VITE_FIREBASE_API_KEY=...
VITE_FIREBASE_PROJECT_ID=your-project-id
VITE_API_URL=https://us-central1-PROJECT_ID.cloudfunctions.net
```

## API Endpoints

```bash
# Get Recommendations
POST https://us-central1-PROJECT_ID.cloudfunctions.net/getRecommendations
{
  "userId": "firebase-uid",
  "limit": 20
}

# Search with Guides
POST https://us-central1-PROJECT_ID.cloudfunctions.net/search
{
  "query": "apartment decor"
}
```

## MongoDB Collections

- `users` – User profiles and interests
- `pins` – Pin data + embeddings
- `boards` – User collections
- `engagements` – User interactions
- `search_guides` – Pre-computed suggestions

## Key Components

### iOS Views
- `LoginView` – Google sign-in
- `FeedView` – Recommendation feed
- `SearchView` – Search + guided suggestions
- `BoardsView` – User collections
- `ProfileView` – User profile

### Dashboard Pages
- `LoginView` – Admin login
- `DashboardView` – Overview stats
- `ContentManagement` – Manage pins
- `UserManagement` – Manage users
- `Analytics` – Engagement metrics

### Firebase Functions
- `processContent` – Storage trigger (image → embedding)
- `getRecommendations` – Vector search endpoint
- `search` – Text search + guides endpoint

## Security Rules

**Firestore**: Users can only read/write own docs
**Storage**: Users can upload to `/users/{uid}/uploads/`
**Admin**: Can manage content via dashboard

## Documentation Index

| Doc | Content |
|-----|---------|
| `architecture.md` | System design, data models, API |
| `setup.md` | Installation & configuration |
| `api-reference.md` | Endpoint documentation |
| `contributing.md` | Code style, workflow |
| `deployment.md` | Production deployment |
| `roadmap.md` | Planned features |

## Useful Links

- Firebase Console: https://console.firebase.google.com
- MongoDB Atlas: https://cloud.mongodb.com
- OpenAI API: https://platform.openai.com/docs
- App Store Connect: https://appstoreconnect.apple.com

## Common Tasks

### Deploy Everything
```bash
firebase deploy
```

### Test Functions Locally
```bash
firebase emulators:start --only functions
```

### Build iOS for Release
```bash
# In Xcode: Product → Scheme → Release
# Then: Product → Archive
```

### Build Dashboard for Production
```bash
cd dashboard
npm run build
firebase deploy --only hosting:dashboard
```

### Check Deployment Status
```bash
firebase deploy --only functions --debug
```

## Project Structure

```
discover/
├── ios-app/          # SwiftUI iOS app
├── dashboard/        # Vue 3 web dashboard
├── functions/        # Firebase Cloud Functions
├── infrastructure/   # Firebase & Terraform configs
├── docs/             # Documentation (6 guides)
└── README.md         # Project overview
```

## Stack Summary

| Layer | Tech |
|-------|------|
| iOS | SwiftUI + Firebase |
| Web | Vue 3 + Tailwind |
| Backend | Firebase Functions (Node.js) |
| Database | MongoDB Atlas + Firestore |
| Auth | Firebase Auth (Google OAuth) |
| Embeddings | OpenAI API |
| Search | MongoDB Vector Search |
| CDN | Firebase Storage |

## Next Steps

1. ✅ Repository scaffolded
2. ⏳ Configure `.env` files
3. ⏳ Deploy Firebase Functions
4. ⏳ Test APIs
5. ⏳ Run iOS app
6. ⏳ Run dashboard
7. ⏳ Seed test data
8. ⏳ Build image upload UI
9. ⏳ Deploy to production

---

See `README.md` for full project overview or `docs/` for detailed guides.
