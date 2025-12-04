// LoginView.swift
// Google Sign-In interface

import SwiftUI
import GoogleSignIn

struct LoginView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var errorMessage = ""
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Spacer()
                
                VStack(spacing: 10) {
                    Image(systemName: "square.grid.2x2")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    
                    Text("Discover")
                        .font(.system(size: 40, weight: .bold))
                    
                    Text("Visual Discovery Engine")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                VStack(spacing: 12) {
                    Button(action: signInWithGoogle) {
                        HStack {
                            Image(systemName: "g.circle")
                            Text("Sign in with Google")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    }
                    
                    if !authViewModel.errorMessage.isEmpty {
                        Text(authViewModel.errorMessage)
                            .font(.caption)
                            .foregroundColor(.red)
                            .padding()
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(4)
                    }
                }
                
                Spacer()
            }
            .padding(20)
        }
    }
    
    private func signInWithGoogle() {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let rootViewController = windowScene.windows.first?.rootViewController else {
            authViewModel.errorMessage = "Could not find root view controller"
            return
        }
        
        Task {
            await authViewModel.signInWithGoogle(presenting: rootViewController)
        }
    }
}

#Preview {
    LoginView()
        .environmentObject(AuthViewModel())
}
