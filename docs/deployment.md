# Deployment Guide

## Deploying to Production

This guide covers deploying the Discover platform to production environments.

## Prerequisites

- All environment variables configured
- MongoDB Atlas cluster set up
- Firebase project configured
- Service account JSON downloaded

## 1. Firebase Functions Deployment

### Build

```bash
cd functions
npm run build
```

### Deploy

```bash
firebase deploy --only functions
```

Monitor logs:
```bash
firebase functions:log
```

## 2. Vue Dashboard Deployment

### Build

```bash
cd dashboard
npm run build
```

### Deploy to Firebase Hosting

```bash
firebase deploy --only hosting:dashboard
```

Your dashboard will be available at:
```
https://YOUR_PROJECT_ID.web.app
```

## 3. iOS App Deployment

### Prerequisites

- Apple Developer Account
- Xcode 14+
- App signing certificate

### Build for App Store

1. In Xcode: **Product** → **Scheme** → **Edit Scheme**
2. Set to **Release**
3. **Product** → **Archive**
4. Sign with distribution certificate
5. Upload to App Store Connect

### TestFlight Beta

```bash
# In Xcode
# Product > Archive > Distribute App > TestFlight
```

## 4. Environment Configuration

### Staging vs Production

Use separate Firebase projects for staging and production:

```bash
# Switch projects
firebase use staging
firebase use production
```

### Secrets Management

Store sensitive data in GitHub Secrets:

```yaml
FIREBASE_PROJECT_ID
FIREBASE_SERVICE_ACCOUNT_KEY
MONGODB_URI
OPENAI_API_KEY
```

Reference in GitHub Actions:
```yaml
env:
  MONGODB_URI: ${{ secrets.MONGODB_URI }}
```

## 5. CI/CD Pipeline (GitHub Actions)

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
      
      - name: Install Firebase CLI
        run: npm install -g firebase-tools
      
      - name: Deploy Functions
        run: |
          cd functions
          npm install
          npm run build
          firebase deploy --only functions --project ${{ secrets.FIREBASE_PROJECT_ID }} --token ${{ secrets.FIREBASE_TOKEN }}
      
      - name: Deploy Dashboard
        run: |
          cd dashboard
          npm install
          npm run build
          firebase deploy --only hosting:dashboard --project ${{ secrets.FIREBASE_PROJECT_ID }} --token ${{ secrets.FIREBASE_TOKEN }}
```

Generate Firebase deploy token:
```bash
firebase login:ci
```

## 6. Database Backups

### MongoDB Atlas

1. Go to MongoDB Atlas Dashboard
2. **Backups** → **Configure backup settings**
3. Enable continuous backups
4. Set retention to 35 days

### Restore from Backup

```bash
# Via MongoDB Atlas CLI
atlas backups restore start
```

## 7. Monitoring & Logging

### Firebase Console

- **Functions**: Monitor execution, errors, performance
- **Hosting**: View traffic and error logs
- **Storage**: Track usage and costs

### Third-Party Monitoring (Optional)

Add Sentry for error tracking:

```typescript
import * as Sentry from "@sentry/node";

Sentry.init({
  dsn: process.env.SENTRY_DSN,
  environment: process.env.NODE_ENV,
});
```

## 8. Security Checklist

Before deploying to production:

- [ ] Firebase Rules enforced (not in test mode)
- [ ] API keys restricted to appropriate origins
- [ ] MongoDB credentials rotated
- [ ] HTTPS enabled on all endpoints
- [ ] CORS configured correctly
- [ ] Sensitive data removed from logs
- [ ] Rate limiting configured
- [ ] Admin accounts have strong passwords
- [ ] Backup strategy in place

## 9. Cost Optimization

### Firebase Functions

- Use smaller memory allocations (256MB if possible)
- Set appropriate timeout values
- Clean up old logs

### MongoDB Atlas

- Right-size cluster (start small, scale as needed)
- Enable auto-scaling for storage
- Use connection pooling
- Archive old engagement data

### Cloud Storage

- Enable versioning only when necessary
- Set lifecycle rules to delete old images
- Serve images through CDN

## 10. Rollback Plan

If deployment fails:

```bash
# Rollback Functions
firebase deploy --only functions --version [VERSION_NUMBER]

# Rollback Hosting
firebase hosting:disable

# Manual rollback (use previous deploy)
firebase deploy --project [PROJECT]
```

## 11. Performance Optimization

### Functions

- Use lazy loading for dependencies
- Cache MongoDB connections
- Implement request/response compression

### Dashboard

- Enable production mode in Vue
- Lazy-load routes
- Optimize bundle size

### iOS

- Use release build (not debug)
- Enable App Store optimization
- Strip debug symbols

## 12. Support & Monitoring URLs

Post-deployment, monitor these dashboards:

- **Firebase Console**: https://console.firebase.google.com
- **MongoDB Atlas**: https://cloud.mongodb.com
- **App Store Connect**: https://appstoreconnect.apple.com
- **GitHub Actions**: https://github.com/YOUR_REPO/actions

## Troubleshooting

### Functions Won't Deploy
```bash
firebase deploy --only functions --debug
```

### Dashboard White Screen
- Check browser console for errors
- Verify Firebase config in `.env`
- Clear browser cache

### iOS App Crashes on Startup
- Check GoogleService-Info.plist is included
- Verify bundle ID matches Firebase project
- Check CocoaPods installation

### MongoDB Connection Timeout
- Verify IP whitelist in Atlas
- Check connection string
- Test with MongoDB Compass

## Ongoing Maintenance

### Weekly
- Review Firebase logs for errors
- Monitor function costs
- Check MongoDB query performance

### Monthly
- Update dependencies
- Review security logs
- Analyze user metrics

### Quarterly
- Load testing
- Penetration testing
- Capacity planning

---

For questions or issues, see `docs/troubleshooting.md` or create a GitHub issue.
