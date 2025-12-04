# Architecture Overview

## System Design

The Discover platform is a full-stack Pinterest-like discovery engine with the following architecture:

```
┌─────────────────┐
│   iOS App       │
│   (SwiftUI)     │
└────────┬────────┘
         │ HTTP/REST
         ▼
┌─────────────────┐
│ Firebase Auth   │
│ Google OAuth    │
└────────┬────────┘
         │
         ├──────────────────────┐
         │                      │
         ▼                      ▼
┌─────────────────┐    ┌──────────────────┐
│ Firebase        │    │ Firebase         │
│ Storage         │    │ Functions        │
│ (images)        │    │ (backend logic)  │
└────────┬────────┘    └────────┬─────────┘
         │                      │
         └──────────┬───────────┘
                    │
                    ▼
         ┌─────────────────────┐
         │  MongoDB Atlas      │
         │  (primary DB)       │
         │                     │
         │ - pins              │
         │ - boards            │
         │ - users             │
         │ - engagements       │
         └─────────┬───────────┘
                   │
                   ▼
         ┌─────────────────────┐
         │ Atlas Vector Search │
         │ (embeddings index)  │
         └─────────────────────┘
         
┌──────────────────────────────┐
│ Vue 3 Dashboard (Admin)      │
│ - Content Management         │
│ - User Analytics             │
│ - System Health              │
└──────────────────────────────┘
```

## Key Components

### 1. iOS App (SwiftUI)
- **Authentication**: Google Sign-In via Firebase
- **UI**: Tab-based navigation (Feed, Search, Boards, Profile)
- **Data**: REST API calls to Firebase Functions
- **Image Handling**: Firebase Storage download URLs + Kingfisher caching

### 2. Firebase Services
- **Auth**: Manages user identity with Google OAuth
- **Storage**: Stores user-uploaded images
- **Functions**: Serverless backend functions (Node.js/TypeScript)
- **Hosting**: (Optional) Serves the Vue dashboard

### 3. MongoDB Atlas
- **Primary Database**: All app data (pins, boards, users, engagements)
- **Vector Search**: Index for embedding-based similarity search
- **Connection**: Firebase Functions → MongoDB via URI

### 4. Firebase Functions
- **processContent**: Triggered on image upload
  - Extracts metadata
  - Calls OpenAI for embeddings
  - Stores pin in MongoDB
  
- **getRecommendations**: HTTP endpoint
  - Takes userId + limit
  - Runs vector search on embeddings
  - Returns top recommendations

- **search**: HTTP endpoint
  - Text search on pins
  - Aggregates tags for guides
  - Returns results + suggestions

### 5. Vue 3 Dashboard
- **Admin Interface**: Content & user management
- **Analytics**: Engagement metrics and charts
- **Authentication**: Firebase Auth (admin-only)

## Data Models

### Pin
```typescript
{
  _id: ObjectId,
  title: string,
  description: string,
  userId: string,
  storageUrl: string,  // gs://bucket/path
  embedding: number[],  // 1536 dims (OpenAI)
  tags: string[],
  createdAt: Date,
  updatedAt: Date,
}
```

### Board
```typescript
{
  _id: ObjectId,
  name: string,
  description: string,
  userId: string,
  pins: string[],  // Pin IDs
  public: boolean,
  createdAt: Date,
  updatedAt: Date,
}
```

### User
```typescript
{
  uid: string,  // Firebase UID
  email: string,
  displayName: string,
  interestProfile: {
    embedding: number[],
    tags: Record<string, number>,
  },
  pinCount: number,
  createdAt: Date,
  lastActivityAt: Date,
}
```

## API Endpoints

### POST /getRecommendations
Get personalized recommendations for a user.

**Request:**
```json
{
  "userId": "firebase-uid",
  "limit": 20
}
```

**Response:**
```json
{
  "recommendations": [
    {
      "id": "pin-id",
      "title": "...",
      "description": "...",
      "storageUrl": "gs://...",
      "tags": ["..."],
      "similarityScore": 0.95
    }
  ]
}
```

### POST /search
Search pins with guided suggestions.

**Request:**
```json
{
  "query": "apartment decor",
  "userId": "firebase-uid"
}
```

**Response:**
```json
{
  "results": [...],
  "guides": ["boho", "minimalist", "cozy"]
}
```

## Content Ingestion Pipeline

1. User uploads image via iOS app to Firebase Storage
2. Firebase Functions **processContent** is triggered
3. Extracts metadata from file (title, description, userId)
4. Calls OpenAI Embeddings API to generate 1536-dim vector
5. Stores pin document in MongoDB `pins` collection
6. Vector is indexed in MongoDB Atlas Vector Search

## Recommendation Flow

1. iOS app calls Firebase Function: `/getRecommendations`
2. Function retrieves user doc from MongoDB
3. Gets user's interest embedding (or uses random for new users)
4. Runs vector similarity search in Atlas Vector Search
5. Returns top K pins by similarity score
6. iOS app displays results with images from Firebase Storage URLs

## Personalization

### User Interest Profile
- Built from saved pins, searches, and engagement
- Aggregated embedding computed from top interests
- Updated periodically (nightly batch job)

### Engagement Tracking
- Clicks, saves, searches logged in `engagements` collection
- Used to refine user profile over time
- Future: train ranking model on engagement features

## Performance Considerations

### Caching
- Image URLs cached on iOS (with TTL)
- Pre-compute recommendations hourly
- Store top 100 guides per query in Firestore

### Indexing
- Full-text index on pins (title + description + tags)
- Vector index on pins.embedding (Atlas Search)
- Composite indexes for filtered searches

### Pagination
- API returns 20 items per page
- iOS uses cursor-based pagination
- Prevents loading entire result set

## Security

### Firebase Rules
- Firestore: Users can only read/write their own docs + public pins
- Storage: Users can only upload to their folder; pins folder is read-only

### MongoDB
- IP whitelist to Firebase Functions
- Read-only API keys for iOS (restricted to /getRecommendations, /search)
- Admin keys for backend processing

## Monitoring & Analytics

- Cloud Functions logs in Firebase Console
- MongoDB Atlas logs for slow queries
- Vue dashboard displays key metrics (DAU, pins/user, search guides)

## Scalability Plan

### Phase 1 (MVP)
- Single MongoDB cluster
- Firebase Functions on-demand
- Simple embedding lookup (no model serving)

### Phase 2
- Add Redis for caching recommendations
- Implement batch job for user profile updates
- GraphQL API for dashboard

### Phase 3
- Multi-region deployment
- Custom embedding model (fine-tuned)
- Graph database for board/pin relationships
- Real-time recommendations using Firestore listeners
