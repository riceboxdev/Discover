# Roadmap

## MVP (v1.0) - Completed Features

### Core
- [x] Firebase Auth (Google Sign-In)
- [x] Basic iOS app (SwiftUI) with tab navigation
- [x] Vue admin dashboard
- [x] MongoDB Atlas integration
- [x] Content ingestion (image upload → embedding)
- [x] Vector search (Atlas Vector Search)
- [x] Feed recommendations
- [x] Search with guided suggestions
- [x] Boards/collections management
- [x] User profiles

## Phase 1 (v1.1) - Next Priority

### Features
- [ ] **Image Upload UI**: Implement image picker and upload in iOS app
- [ ] **Auto-tagging**: Use Vision API to auto-generate pin tags
- [ ] **Board Management**: Full CRUD for boards in iOS and dashboard
- [ ] **Pin Detail View**: Expand related pins, engagement tracking
- [ ] **User Interest Profile**: Compute aggregated user embeddings
- [ ] **Search Analytics**: Track search queries and guide performance

### Infrastructure
- [ ] CI/CD Pipeline (GitHub Actions for automatic deployment)
- [ ] Staging environment setup
- [ ] Seed data script with realistic data
- [ ] Monitoring dashboard (Firebase + Sentry)
- [ ] Load testing

## Phase 2 (v1.2) - Growth Features

### User Experience
- [ ] **Infinite Scroll**: Improve pagination on feeds
- [ ] **Offline Mode**: Cache pins and recommendations locally
- [ ] **Notifications**: Push notifications for saved pins, trending content
- [ ] **Social Features**: Follow other users, see their boards
- [ ] **Advanced Search**: Filters by date, popularity, user
- [ ] **Collections**: Organize boards into collections

### Backend
- [ ] **Caching Layer**: Redis for frequent queries (recommendations)
- [ ] **Batch Jobs**: Nightly user profile updates
- [ ] **Engagement Tracking**: Full analytics pipeline
- [ ] **Content Moderation**: Spam detection and user reporting
- [ ] **Graph Database**: Enhanced relationships (user-pin-board)

### Dashboard
- [ ] **Real-time Analytics**: Live metrics and charts
- [ ] **Content Moderation UI**: Review and approve pins
- [ ] **User Management**: Ban users, reset accounts
- [ ] **A/B Testing Console**: Run and track experiments
- [ ] **Recommendation Tuning**: Adjust ranking algorithm parameters

## Phase 3 (v2.0) - Scaling & Intelligence

### ML/AI Enhancements
- [ ] **Custom Embedding Model**: Fine-tune embeddings for domain
- [ ] **Ranking ML Model**: Train model on engagement data
- [ ] **Auto Board Naming**: Generate board names from pins
- [ ] **Auto Board Sections**: Cluster pins into sections with names
- [ ] **Trend Detection**: Identify trending topics/guides
- [ ] **Personalization**: Per-user ranking adjustments

### Platform Expansion
- [ ] **Multi-language Support**: Localization for guides and UI
- [ ] **Web App**: Build web version alongside iOS
- [ ] **Desktop App**: Electron desktop client
- [ ] **API Marketplace**: Public API for third-party integrations
- [ ] **Webhook Support**: Post pin updates to external services

### Performance & Scale
- [ ] **Multi-region Deployment**: Serve users globally
- [ ] **GraphQL API**: Replace REST with GraphQL
- [ ] **Real-time Sync**: WebSocket support for live updates
- [ ] **Advanced Caching**: Geographically distributed cache
- [ ] **Horizontal Scaling**: Prepare infrastructure for 100K+ users

## Phase 4 (v3.0) - Enterprise Features

### Monetization
- [ ] **Premium Accounts**: Paid tiers with advanced features
- [ ] **Creator Program**: Revenue sharing for popular creators
- [ ] **Ads**: Sponsored pins and guided suggestions
- [ ] **Analytics Pro**: Advanced metrics for creators

### Administration
- [ ] **Role-Based Access Control**: Fine-grained permissions
- [ ] **Audit Logging**: Track all admin actions
- [ ] **Compliance**: GDPR, CCPA compliance tools
- [ ] **Data Export**: Allow users to export their data
- [ ] **SSO Integration**: Enterprise SSO (SAML/OAuth)

## Community Contributions

We welcome contributions! Priority areas:
1. [ ] Unit tests for Cloud Functions
2. [ ] E2E tests for iOS app
3. [ ] Integration tests for API
4. [ ] Performance optimizations
5. [ ] Documentation improvements
6. [ ] Bug fixes

See `docs/contributing.md` for how to contribute.

## Known Limitations

### Current
- [ ] No image upload UI yet (test with Firebase Console)
- [ ] Embeddings are placeholders (no real OpenAI integration)
- [ ] No pagination on search results
- [ ] No offline support
- [ ] iOS app iOS 14+ only (consider supporting iOS 13)
- [ ] No authentication required for API endpoints

### Future Work
- [ ] Auto-scaling for MongoDB (requires cluster tier upgrade)
- [ ] Real-time updates (requires Firestore listeners or WebSocket)
- [ ] Graph-based recommendations (currently similarity-based)
- [ ] Multi-user collaboration on boards

## Success Metrics

By end of each phase, we aim to achieve:

### v1.1
- [ ] 100% API endpoint coverage tested
- [ ] Image upload and processing working end-to-end
- [ ] 1,000+ seed pins in dev environment
- [ ] <200ms API response times

### v1.2
- [ ] 10,000+ users on staging
- [ ] <500ms feed load times
- [ ] 99% uptime
- [ ] A/B test framework in place

### v2.0
- [ ] 1M+ pins indexed
- [ ] Custom ML model with 0.9+ precision
- [ ] Multi-region deployment active
- [ ] 95%+ user retention (month 1 → month 2)

## Questions or Ideas?

Open a GitHub Discussion or Issue to propose new features!

---

Last Updated: January 2025
