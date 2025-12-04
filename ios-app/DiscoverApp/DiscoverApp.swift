// DiscoverApp.swift
// Main entry point for the app

import SwiftUI
import Firebase

@main
struct DiscoverApp: App {
    @StateObject var authViewModel = AuthViewModel()
    
    init() {
        // Initialize Firebase
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            if authViewModel.isLoggedIn {
                TabView {
                    FeedView()
                        .tabItem {
                            Label("Explore", systemImage: "square.grid.2x2")
                        }
                    
                    SearchView()
                        .tabItem {
                            Label("Search", systemImage: "magnifyingglass")
                        }
                    
                    BoardsView()
                        .tabItem {
                            Label("Boards", systemImage: "bookmark")
                        }
                    
                    ProfileView()
                        .tabItem {
                            Label("Profile", systemImage: "person")
                        }
                }
            } else {
                LoginView()
                    .environmentObject(authViewModel)
            }
        }
    }
}
