import Foundation
import SwiftUI
import AuthenticationServices

class AuthManager: ObservableObject {
    @Published var isAuthenticated = false
    @Published var currentUser: User?
    
    init() {
        checkAuthStatus()
    }
    
    func checkAuthStatus() {
        // Check if user is logged in via Supabase
        // This is a simplified version - you'll need to implement actual Supabase auth
        if let userData = UserDefaults.standard.data(forKey: "currentUser"),
           let user = try? JSONDecoder().decode(User.self, from: userData) {
            self.currentUser = user
            self.isAuthenticated = true
        }
    }
    
    func signInWithApple(authorization: ASAuthorization) async {
        // Implement Apple Sign In with Supabase
        // This is a placeholder - you'll need to integrate with Supabase Auth
        guard let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential else {
            return
        }
        
        // Create user object
        let user = User(
            id: UUID().uuidString,
            email: appleIDCredential.email,
            username: appleIDCredential.user,
            displayName: appleIDCredential.fullName?.givenName,
            favoriteAircraftType: nil,
            favoriteAirline: nil,
            totalSpots: 0,
            uniqueAircraftTypes: 0,
            uniqueAirlines: 0
        )
        
        // Save to UserDefaults (temporary - should use Supabase)
        if let encoded = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(encoded, forKey: "currentUser")
        }
        
        await MainActor.run {
            self.currentUser = user
            self.isAuthenticated = true
        }
    }
    
    func signInWithEmail(email: String, password: String) async {
        // Implement email sign in with Supabase
        // This is a placeholder
        let user = User(
            id: UUID().uuidString,
            email: email,
            username: email.components(separatedBy: "@").first,
            displayName: email.components(separatedBy: "@").first,
            favoriteAircraftType: nil,
            favoriteAirline: nil,
            totalSpots: 0,
            uniqueAircraftTypes: 0,
            uniqueAirlines: 0
        )
        
        if let encoded = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(encoded, forKey: "currentUser")
        }
        
        await MainActor.run {
            self.currentUser = user
            self.isAuthenticated = true
        }
    }
    
    func signOut() {
        UserDefaults.standard.removeObject(forKey: "currentUser")
        currentUser = nil
        isAuthenticated = false
    }
    
    func updateProfile(displayName: String, favoriteAircraft: String, favoriteAirline: String) {
        guard var user = currentUser else { return }
        
        user.displayName = displayName
        user.favoriteAircraftType = favoriteAircraft
        user.favoriteAirline = favoriteAirline
        
        if let encoded = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(encoded, forKey: "currentUser")
        }
        
        self.currentUser = user
    }
}