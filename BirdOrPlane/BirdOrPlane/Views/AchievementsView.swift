import SwiftUI

struct AchievementsView: View {
    @StateObject private var achievementsService = AchievementsService()
    @State private var selectedCategory: String = "All"
    
    let categories = ["All", "Aircraft", "Airline", "Milestone", "Rare"]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Progress Overview
                    VStack(spacing: 12) {
                        Text("Achievement Progress")
                            .font(.headline)
                            .foregroundColor(.gray)
                        
                        ProgressView(value: Double(achievementsService.unlockedCount),
                                   total: Double(achievementsService.totalCount))
                            .tint(.blue)
                        
                        Text("\(achievementsService.unlockedCount) of \(achievementsService.totalCount) unlocked")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.ultraThinMaterial)
                    )
                    .padding(.horizontal)
                    
                    // Category Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(categories, id: \.self) { category in
                                CategoryChip(
                                    title: category,
                                    isSelected: selectedCategory == category
                                ) {
                                    selectedCategory = category
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Achievements Grid
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        ForEach(filteredAchievements) { achievement in
                            AchievementCard(achievement: achievement)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.bottom, 100)
            }
            .navigationTitle("Achievements")
            .navigationBarTitleDisplayMode(.large)
        }
        .onAppear {
            achievementsService.fetchAchievements()
        }
    }
    
    var filteredAchievements: [Achievement] {
        if selectedCategory == "All" {
            return achievementsService.achievements
        } else {
            return achievementsService.achievements.filter { 
                $0.category.lowercased() == selectedCategory.lowercased()
            }
        }
    }
}

struct CategoryChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .foregroundColor(isSelected ? .white : .gray)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(isSelected ? Color.blue : Color.gray.opacity(0.2))
                )
        }
    }
}

struct AchievementCard: View {
    let achievement: Achievement
    
    var body: some View {
        VStack(spacing: 12) {
            // Icon
            ZStack {
                Circle()
                    .fill(achievement.isUnlocked ? 
                          Color.blue.opacity(0.2) : 
                          Color.gray.opacity(0.1))
                    .frame(width: 60, height: 60)
                
                Image(systemName: achievement.iconName)
                    .font(.title)
                    .foregroundColor(achievement.isUnlocked ? .blue : .gray)
            }
            
            // Title and Description
            VStack(spacing: 4) {
                Text(achievement.name)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .foregroundColor(achievement.isUnlocked ? .primary : .gray)
                
                Text(achievement.description)
                    .font(.caption2)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.gray)
                    .lineLimit(2)
            }
            
            // Points
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .font(.caption)
                Text("\(achievement.points)")
                    .font(.caption)
                    .fontWeight(.semibold)
            }
            .foregroundColor(achievement.isUnlocked ? .yellow : .gray)
            
            if achievement.isUnlocked, let unlockedAt = achievement.unlockedAt {
                Text(unlockedAt.formatted(date: .abbreviated, time: .omitted))
                    .font(.caption2)
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(achievement.isUnlocked ? Color.blue.opacity(0.3) : Color.clear, lineWidth: 2)
                )
        )
    }
}