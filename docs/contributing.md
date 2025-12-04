# Contributing Guide

## Getting Started

1. Clone the repository
2. Follow [Setup Guide](setup.md) to configure development environment
3. Create a feature branch: `git checkout -b feature/your-feature`
4. Make changes and test locally
5. Submit a pull request

## Project Structure

```
discover/
├── ios-app/              # SwiftUI iOS application
│   └── DiscoverApp/
│       ├── Models/       # Data structures
│       ├── Views/        # SwiftUI views
│       ├── ViewModels/   # Business logic
│       └── DiscoverApp.swift
├── dashboard/            # Vue 3 admin dashboard
│   └── src/
│       ├── components/
│       ├── views/
│       ├── router.ts
│       └── main.ts
├── functions/            # Firebase Cloud Functions
│   └── src/
│       ├── index.ts      # Function definitions
│       └── models.ts     # TypeScript interfaces
├── infrastructure/       # Terraform and configs
├── docs/                 # Documentation
└── README.md
```

## Code Style

### Swift (iOS)
- Use SwiftUI for all new UI
- Follow Apple's Swift style guide
- Use `@Published` for reactive properties
- Document complex functions with comments

Example:
```swift
/// Fetches recommendations based on user interests
/// - Parameters:
///   - userId: Firebase user ID
/// - Returns: Array of Pin objects
func fetchRecommendations(userId: String) async throws -> [Pin] {
    // Implementation
}
```

### TypeScript (Functions & Dashboard)
- Use `const` and `let` (no `var`)
- Add type annotations for function parameters and returns
- Use `async/await` instead of `.then()`
- Format with Prettier (run `npm run lint --fix`)

Example:
```typescript
async function getRecommendations(
  userId: string,
  limit: number = 20
): Promise<Pin[]> {
  // Implementation
}
```

### Vue (Dashboard)
- Use Composition API with `<script setup>`
- Keep components focused and reusable
- Use props and emits for communication
- Add JSDoc comments for complex logic

Example:
```vue
<script setup lang="ts">
import { ref, computed } from 'vue'

interface Props {
  userId: string
  limit?: number
}

const props = withDefaults(defineProps<Props>(), {
  limit: 20
})

// Component logic
</script>
```

## Development Workflow

### Local Testing

**iOS App**
```bash
# Open in Xcode
open ios-app/DiscoverApp.xcworkspace

# Run on simulator (Cmd+R in Xcode)
```

**Dashboard**
```bash
cd dashboard
npm run dev
# Opens http://localhost:5173
```

**Firebase Functions**
```bash
cd functions
npm run serve
# Starts emulator on localhost:5001
```

### Running Tests

```bash
# iOS (in Xcode)
Cmd+U

# Functions
cd functions
npm test

# Dashboard
cd dashboard
npm test
```

## Adding New Features

### Adding a New Firebase Function

1. Create function in `functions/src/index.ts`
2. Export as named function
3. Deploy: `firebase deploy --only functions`
4. Add documentation to `docs/api-reference.md`

Example:
```typescript
export const newFunction = functions.https.onRequest(async (req, res) => {
  // Implementation
  res.json({ success: true })
})
```

### Adding a New iOS View

1. Create `.swift` file in `ios-app/DiscoverApp/Views/`
2. Implement SwiftUI view
3. Add navigation link in `DiscoverApp.swift` or parent view
4. Test in preview with `#Preview`

Example:
```swift
struct NewView: View {
    var body: some View {
        VStack {
            Text("New Feature")
        }
    }
}

#Preview {
    NewView()
}
```

### Adding a Dashboard Component

1. Create `.vue` file in `dashboard/src/components/` or `views/`
2. Implement with Composition API
3. Add route to `dashboard/src/router.ts` if it's a page
4. Test in dev server

Example:
```vue
<script setup lang="ts">
import { ref } from 'vue'

const data = ref([])
</script>

<template>
  <div>{{ data }}</div>
</template>
```

## Database Migrations

When adding new collections or fields to MongoDB:

1. Document the schema in `docs/models.md`
2. Create a migration script in `functions/migrations/`
3. Test on a dev cluster
4. Document in PR description

Example migration:
```typescript
// functions/migrations/add-user-preferences.ts
async function migrate() {
  const db = client.db('discover')
  await db.collection('users').updateMany(
    {},
    { $set: { preferences: {} } }
  )
}
```

## Performance Considerations

- **iOS**: Use `@StateObject` for view models, avoid unnecessary re-renders
- **Backend**: Index frequently queried fields in MongoDB
- **Dashboard**: Lazy-load large lists, use pagination
- **Functions**: Keep execution time < 60s, use connection pooling

## Security Guidelines

- Never commit `.env` files or API keys
- Use Firebase Security Rules for data access control
- Validate all user input on backend
- Use HTTPS for all external APIs
- Sanitize user input before storing in database

## Testing Checklist

Before submitting a PR:

- [ ] Code follows style guide
- [ ] All tests pass locally
- [ ] No console errors/warnings
- [ ] Feature works on target platform (iOS/web)
- [ ] Documentation updated
- [ ] No hardcoded secrets or test data

## Submitting a Pull Request

1. Push to your feature branch
2. Create PR with clear title and description
3. Link any related issues
4. Wait for code review
5. Address feedback and re-request review
6. Merge once approved

PR Title Format:
```
[TYPE] Brief description

feat: Add new feature
fix: Fix bug
docs: Update documentation
refactor: Restructure code
```

## Asking for Help

- Check existing issues and discussions
- Post in project discussions or GitHub issues
- Include minimal reproducible example
- Share relevant logs or error messages

## Resources

- [Firebase Documentation](https://firebase.google.com/docs)
- [SwiftUI Tutorials](https://developer.apple.com/tutorials/SwiftUI)
- [Vue 3 Guide](https://vuejs.org/guide/)
- [MongoDB Atlas Docs](https://docs.atlas.mongodb.com/)
- [OpenAI API Docs](https://platform.openai.com/docs)

## Code Review Process

Code is reviewed by project maintainers. Expect feedback on:
- Code quality and style
- Performance implications
- Security considerations
- Test coverage
- Documentation completeness

Be open to suggestions and iterate quickly!
