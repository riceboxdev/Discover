# Discover iOS App

A SwiftUI-based iOS app for a Pinterest-like discovery engine.

## Prerequisites

- Xcode 14+
- Swift 5.7+
- iOS 14.0+
- CocoaPods

## Setup

### 1. Add Google Sign-In

Download `GoogleService-Info.plist` from your Firebase project console and add it to the Xcode project:

```bash
# Copy the file to the root of ios-app/
cp ~/Downloads/GoogleService-Info.plist ios-app/DiscoverApp/
```

In Xcode, select **File > Add Files to "DiscoverApp"** and choose `GoogleService-Info.plist`.

### 2. Install Dependencies

```bash
cd ios-app
pod install
open DiscoverApp.xcworkspace
```

### 3. Configure Signing

In Xcode:
1. Select **DiscoverApp** target
2. Go to **Signing & Capabilities**
3. Select your team and enable signing
4. Add **Sign in with Apple** capability (required for Google Sign-In)

### 4. Update Bundle ID

Change the bundle ID in Xcode to match your Firebase project configuration.

## Project Structure

```
ios-app/
├── DiscoverApp/
│   ├── Models/
│   │   ├── Pin.swift
│   │   ├── Board.swift
│   │   └── User.swift
│   ├── Views/
│   │   ├── LoginView.swift
│   │   ├── FeedView.swift
│   │   ├── DetailView.swift
│   │   └── ProfileView.swift
│   ├── ViewModels/
│   │   ├── AuthViewModel.swift
│   │   └── FeedViewModel.swift
│   └── DiscoverApp.swift
├── Podfile
└── README.md
```

## Key Features

- **Google Sign-In**: Authenticate with Firebase
- **Feed Display**: Browse pins with infinite scroll
- **Pin Details**: View related recommendations
- **Boards**: Save pins to collections
- **Search**: Discover content with guided search

## Dependencies

- **Firebase/Auth**: Google Sign-In
- **Firebase/Firestore**: Real-time data sync (optional)
- **Firebase/Storage**: Image upload
- **Kingfisher**: Image caching (recommended)

## Development

### Build & Run

```bash
# In Xcode, select a simulator or device and press Cmd+R
```

### Testing

```bash
# Run unit tests
Cmd+U in Xcode
```

## Deployment

See `../docs/deployment.md` for App Store submission steps.

## Next Steps

- [ ] Implement Google Sign-In flow
- [ ] Build feed UI with image cards
- [ ] Add search with guided suggestions
- [ ] Implement image upload to Firebase Storage
- [ ] Add recommendations from backend API
- [ ] Build board management UI
- [ ] Implement offline mode with Realm sync

## License

MIT
