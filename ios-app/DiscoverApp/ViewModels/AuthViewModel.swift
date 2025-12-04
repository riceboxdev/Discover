// AuthViewModel.swift
// Handles Firebase authentication

import SwiftUI
import Firebase
import GoogleSignIn

@MainActor
class AuthViewModel: ObservableObject {
    @Published var isLoggedIn = false
    @Published var user: User?
    @Published var errorMessage = ""
    
    private var auth = Auth.auth()
    
    init() {
        // Check if user is already logged in
        if let currentUser = auth.currentUser {
            self.user = User(uid: currentUser.uid, email: currentUser.email ?? "")
            self.isLoggedIn = true
        }
        
        // Listen to auth state changes
        auth.addStateDidChangeListener { [weak self] _, user in
            DispatchQueue.main.async {
                if let user = user {
                    self?.user = User(uid: user.uid, email: user.email ?? "")
                    self?.isLoggedIn = true
                } else {
                    self?.isLoggedIn = false
                    self?.user = nil
                }
            }
        }
    }
    
    func signInWithGoogle(presenting: UIViewController) async {
        guard let clientID = FirebaseApp.app()?.options.clientID else {
            errorMessage = "Could not get Firebase client ID"
            return
        }
        
        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config
        
        do {
            let result = try await GIDSignIn.sharedInstance.signIn(withPresenting: presenting)
            
            guard let idToken = result.user.idToken?.tokenString else {
                errorMessage = "Failed to get ID token"
                return
            }
            
            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken,
                accessToken: result.user.accessToken.tokenString
            )
            
            let authResult = try await auth.signIn(with: credential)
            self.user = User(uid: authResult.user.uid, email: authResult.user.email ?? "")
            self.isLoggedIn = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func signOut() {
        do {
            try auth.signOut()
            GIDSignIn.sharedInstance.signOut()
            self.isLoggedIn = false
            self.user = nil
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
