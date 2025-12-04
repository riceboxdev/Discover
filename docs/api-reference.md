# API Reference

## Firebase Functions API

All endpoints are HTTPS and require valid request bodies in JSON format.

### Base URL

```
https://us-central1-YOUR_PROJECT_ID.cloudfunctions.net/
```

---

## Endpoints

### POST /getRecommendations

Get personalized content recommendations for a user.

**Description**
Returns a paginated list of pins similar to the user's interests based on vector embeddings. For new users, returns popular pins.

**Request**
```bash
curl -X POST \
  https://us-central1-project-id.cloudfunctions.net/getRecommendations \
  -H "Content-Type: application/json" \
  -d '{
    "userId": "firebase-user-id",
    "limit": 20
  }'
```

**Parameters**
| Name | Type | Required | Description |
|------|------|----------|-------------|
| userId | string | ✓ | Firebase user ID |
| limit | number | | Number of recommendations (default: 20, max: 100) |

**Response (200)**
```json
{
  "recommendations": [
    {
      "id": "614c5a7b1d5c8c2a1e8f9a3b",
      "title": "Modern Kitchen Design",
      "description": "Sleek minimalist kitchen with island",
      "userId": "user-123",
      "storageUrl": "gs://bucket/pins/614c5a7b.jpg",
      "tags": ["kitchen", "modern", "design"],
      "createdAt": "2024-01-15T10:30:00Z",
      "similarityScore": 0.945
    }
  ]
}
```

**Error Responses**

| Status | Error | Reason |
|--------|-------|--------|
| 400 | userId is required | Missing userId parameter |
| 500 | Failed to get recommendations | Database error or vector search failed |

---

### POST /search

Search pins and get contextual filter suggestions.

**Description**
Performs full-text search on pins and returns top results along with suggested guide filters based on the top results' tags.

**Request**
```bash
curl -X POST \
  https://us-central1-project-id.cloudfunctions.net/search \
  -H "Content-Type: application/json" \
  -d '{
    "query": "apartment decor",
    "userId": "firebase-user-id"
  }'
```

**Parameters**
| Name | Type | Required | Description |
|------|------|----------|-------------|
| query | string | ✓ | Search query (e.g., "apartment decor") |
| userId | string | | Firebase user ID (for personalized ranking) |

**Response (200)**
```json
{
  "results": [
    {
      "id": "614c5a7b1d5c8c2a1e8f9a3b",
      "title": "Cozy Apartment Decor",
      "description": "Warm, inviting apartment styling",
      "storageUrl": "gs://bucket/pins/614c5a7b.jpg",
      "tags": ["apartment", "cozy", "decor"]
    }
  ],
  "guides": ["boho", "minimalist", "plants", "furniture"]
}
```

**Error Responses**

| Status | Error | Reason |
|--------|-------|--------|
| 400 | query is required | Missing query parameter |
| 500 | Search failed | Database error or text index issue |

---

### POST /processContent (Storage Trigger)

**Note**: This is an automatic trigger, not a user-facing endpoint.

**Description**
Triggered automatically when a user uploads an image to Firebase Storage. Extracts metadata, generates embeddings, and saves pin data to MongoDB.

**Triggered By**
- File upload to `gs://YOUR_BUCKET/users/{userId}/uploads/{filename}`

**Processing Steps**
1. Download file from Storage
2. Extract metadata (title, description, userId)
3. Call OpenAI Embeddings API (text-embedding-3-small)
4. Create pin document in MongoDB `pins` collection
5. Update user document with pinCount

**Example Metadata** (set via Storage upload metadata)
```json
{
  "title": "Beautiful Sunset",
  "description": "Golden hour photo from mountain peak",
  "userId": "firebase-uid"
}
```

**Stored Document**
```json
{
  "_id": ObjectId("..."),
  "title": "Beautiful Sunset",
  "description": "Golden hour photo from mountain peak",
  "userId": "firebase-uid",
  "storageUrl": "gs://bucket/users/firebase-uid/uploads/sunset.jpg",
  "embedding": [0.123, 0.456, ...],  // 1536 dimensions
  "tags": [],
  "createdAt": "2024-01-15T10:30:00Z",
  "updatedAt": "2024-01-15T10:30:00Z"
}
```

---

## Data Models

### Pin

```typescript
interface Pin {
  _id: ObjectId;
  title: string;
  description: string;
  userId: string;            // Uploader's Firebase UID
  storageUrl: string;        // gs://bucket/path
  embedding: number[];       // 1536 dimensions (OpenAI)
  tags: string[];            // Auto-extracted tags
  createdAt: Date;
  updatedAt: Date;
}
```

### Board

```typescript
interface Board {
  _id: ObjectId;
  name: string;
  description?: string;
  userId: string;            // Owner's Firebase UID
  pins: string[];            // Array of Pin IDs
  public: boolean;
  createdAt: Date;
  updatedAt: Date;
}
```

### User

```typescript
interface User {
  uid: string;               // Firebase UID (primary key)
  email: string;
  displayName?: string;
  profileImageUrl?: string;
  interestProfile?: {
    embedding: number[];     // Aggregated user embedding
    tags: Record<string, number>;
  };
  pinCount: number;
  createdAt: Date;
  lastActivityAt: Date;
}
```

### Engagement

```typescript
interface Engagement {
  _id: ObjectId;
  userId: string;
  pinId: string;
  type: "click" | "save" | "search";
  query?: string;            // For search engagements
  timestamp: Date;
}
```

---

## Error Handling

All endpoints return JSON error responses:

```json
{
  "error": "Human-readable error message"
}
```

Common HTTP status codes:
- **400** Bad Request – Invalid or missing parameters
- **401** Unauthorized – User not authenticated (if required)
- **500** Internal Server Error – Server-side exception

---

## Rate Limiting

No explicit rate limiting implemented in MVP. Consider adding in production:
- Firebase Functions: 1000 concurrent executions by default
- MongoDB: Depends on your cluster tier
- OpenAI API: 3 requests/minute on free tier

---

## Authentication

Firebase Functions endpoints do **not** require Firebase Auth tokens by default in this implementation. For production, add auth checks:

```typescript
// Example: Add auth middleware to HTTP functions
if (!request.headers.authorization) {
  res.status(401).json({ error: 'Unauthorized' });
  return;
}
```

---

## Examples

### iOS Swift Example

```swift
// Get recommendations
func fetchRecommendations(userId: String) async throws {
    let endpoint = "https://us-central1-project-id.cloudfunctions.net/getRecommendations"
    var request = URLRequest(url: URL(string: endpoint)!)
    request.httpMethod = "POST"
    request.setValue("application/json", forHTTPHeaderField: "Content-Type")
    
    let body: [String: Any] = ["userId": userId, "limit": 20]
    request.httpBody = try JSONSerialization.data(withJSONObject: body)
    
    let (data, _) = try await URLSession.shared.data(for: request)
    let response = try JSONDecoder().decode([String: [Pin]].self, from: data)
    let pins = response["recommendations"] ?? []
}
```

### JavaScript/Node Example

```javascript
// Search with guided suggestions
async function search(query) {
  const response = await fetch(
    'https://us-central1-project-id.cloudfunctions.net/search',
    {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ query })
    }
  );
  
  const data = await response.json();
  console.log('Results:', data.results);
  console.log('Guides:', data.guides);
}
```

---

## Monitoring

Monitor function performance via Firebase Console:
- Go to **Functions** → **Details**
- View execution count, errors, and latency
- Check logs: `firebase functions:log`

---

## Limitations & Future Work

- [ ] No authentication required (add custom tokens for production)
- [ ] No pagination on search results (implement cursor-based)
- [ ] No caching layer (add Redis)
- [ ] No rate limiting
- [ ] Manual tag extraction (implement auto-tagging with Vision API)

See `docs/roadmap.md` for planned enhancements.
