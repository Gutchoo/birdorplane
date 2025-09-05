import SwiftUI
import AuthenticationServices

struct ProfileView: View {
    @EnvironmentObject var authManager: AuthManager
    @State private var showingEditProfile = false
    @State private var showingSettings = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    VStack(spacing: 16) {
                        // Avatar
                        ZStack {
                            Circle()
                                .fill(LinearGradient(
                                    colors: [.blue, .purple],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ))
                                .frame(width: 100, height: 100)
                            
                            Text(authManager.currentUser?.displayName?.prefix(2).uppercased() ?? "U")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        }
                        
                        VStack(spacing: 4) {
                            Text(authManager.currentUser?.displayName ?? "User")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("@\(authManager.currentUser?.username ?? "username")")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        
                        Button(action: { showingEditProfile = true }) {
                            Text("Edit Profile")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 8)
                                .background(Color.blue)
                                .cornerRadius(20)
                        }
                    }
                    .padding()
                    
                    // Favorites Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Favorites")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        VStack(spacing: 12) {
                            FavoriteRow(
                                icon: "airplane",
                                title: "Favorite Aircraft",
                                value: authManager.currentUser?.favoriteAircraftType ?? "Not set"
                            )
                            
                            FavoriteRow(
                                icon: "building.2",
                                title: "Favorite Airline",
                                value: authManager.currentUser?.favoriteAirline ?? "Not set"
                            )
                        }
                        .padding(.horizontal)
                    }
                    
                    // Settings Section
                    VStack(spacing: 0) {
                        SettingsRow(
                            icon: "bell",
                            title: "Notifications",
                            action: { }
                        )
                        
                        SettingsRow(
                            icon: "lock",
                            title: "Privacy",
                            action: { }
                        )
                        
                        SettingsRow(
                            icon: "questionmark.circle",
                            title: "Help & Support",
                            action: { }
                        )
                        
                        SettingsRow(
                            icon: "info.circle",
                            title: "About",
                            action: { }
                        )
                    }
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.ultraThinMaterial)
                    )
                    .padding(.horizontal)
                    
                    // Sign Out Button
                    Button(action: {
                        authManager.signOut()
                    }) {
                        HStack {
                            Image(systemName: "arrow.left.circle")
                            Text("Sign Out")
                        }
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.red.opacity(0.1))
                        )
                    }
                    .padding(.horizontal)
                    
                    // App Version
                    Text("Version 1.0.0")
                        .font(.caption)
                        .foregroundColor(.gray)
                        .padding(.bottom, 100)
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
        }
        .sheet(isPresented: $showingEditProfile) {
            EditProfileView()
        }
    }
}

struct FavoriteRow: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.blue)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.gray)
                Text(value)
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
        )
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .font(.body)
                    .foregroundColor(.blue)
                    .frame(width: 30)
                
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.primary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding()
        }
    }
}

struct EditProfileView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var authManager: AuthManager
    @State private var displayName = ""
    @State private var favoriteAircraft = ""
    @State private var favoriteAirline = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section("Profile Information") {
                    TextField("Display Name", text: $displayName)
                }
                
                Section("Favorites") {
                    TextField("Favorite Aircraft", text: $favoriteAircraft)
                    TextField("Favorite Airline", text: $favoriteAirline)
                }
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        authManager.updateProfile(
                            displayName: displayName,
                            favoriteAircraft: favoriteAircraft,
                            favoriteAirline: favoriteAirline
                        )
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
        .onAppear {
            displayName = authManager.currentUser?.displayName ?? ""
            favoriteAircraft = authManager.currentUser?.favoriteAircraftType ?? ""
            favoriteAirline = authManager.currentUser?.favoriteAirline ?? ""
        }
    }
}