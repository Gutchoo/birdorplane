import Foundation

struct Achievement: Codable, Identifiable {
    let id: String
    let name: String
    let description: String
    let category: String
    let iconName: String
    let badgeColor: String?
    let points: Int
    let criteria: [String: Any]?
    let sortOrder: Int
    let isActive: Bool
    let isSecret: Bool
    let createdAt: Date?
    
    // User-specific fields
    var isUnlocked: Bool = false
    var unlockedAt: Date?
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case description
        case category
        case iconName = "icon_name"
        case badgeColor = "badge_color"
        case points
        case criteria
        case sortOrder = "sort_order"
        case isActive = "is_active"
        case isSecret = "is_secret"
        case createdAt = "created_at"
        case isUnlocked = "is_unlocked"
        case unlockedAt = "unlocked_at"
    }
    
    // Mock data for development
    static func mockAchievements() -> [Achievement] {
        let now = Date()
        return [
            Achievement(
                id: "1",
                name: "First Flight",
                description: "Spot your first aircraft",
                category: "milestone",
                iconName: "airplane",
                badgeColor: "blue",
                points: 5,
                criteria: ["type": "spot_count", "count": 1],
                sortOrder: 1,
                isActive: true,
                isSecret: false,
                createdAt: now,
                isUnlocked: true,
                unlockedAt: Calendar.current.date(byAdding: .day, value: -5, to: now)
            ),
            Achievement(
                id: "2",
                name: "Jumbo Jet Hunter",
                description: "Spot a Boeing 747",
                category: "aircraft",
                iconName: "airplane.circle",
                badgeColor: "purple",
                points: 20,
                criteria: ["type": "aircraft_model", "model": "B744"],
                sortOrder: 2,
                isActive: true,
                isSecret: false,
                createdAt: now,
                isUnlocked: false,
                unlockedAt: nil
            ),
            Achievement(
                id: "3",
                name: "Sky Watcher",
                description: "Spot 10 different aircraft",
                category: "milestone",
                iconName: "eye",
                badgeColor: "green",
                points: 15,
                criteria: ["type": "spot_count", "count": 10],
                sortOrder: 3,
                isActive: true,
                isSecret: false,
                createdAt: now,
                isUnlocked: false,
                unlockedAt: nil
            ),
            Achievement(
                id: "4",
                name: "American Classic",
                description: "Spot an American Airlines flight",
                category: "airline",
                iconName: "flag",
                badgeColor: "red",
                points: 10,
                criteria: ["type": "airline", "iata_code": "AA"],
                sortOrder: 4,
                isActive: true,
                isSecret: false,
                createdAt: now,
                isUnlocked: true,
                unlockedAt: Calendar.current.date(byAdding: .day, value: -2, to: now)
            ),
            Achievement(
                id: "5",
                name: "AR Pioneer",
                description: "Spot your first plane using AR",
                category: "milestone",
                iconName: "camera.viewfinder",
                badgeColor: "orange",
                points: 10,
                criteria: ["type": "spot_method", "method": "ar"],
                sortOrder: 5,
                isActive: true,
                isSecret: false,
                createdAt: now,
                isUnlocked: true,
                unlockedAt: Calendar.current.date(byAdding: .day, value: -3, to: now)
            ),
            Achievement(
                id: "6",
                name: "Super Jumbo",
                description: "Spot an Airbus A380",
                category: "aircraft",
                iconName: "airplane.departure",
                badgeColor: "indigo",
                points: 30,
                criteria: ["type": "aircraft_model", "model": "A388"],
                sortOrder: 6,
                isActive: true,
                isSecret: false,
                createdAt: now,
                isUnlocked: false,
                unlockedAt: nil
            ),
            Achievement(
                id: "7",
                name: "Close Encounter",
                description: "Spot a plane within 5km",
                category: "rare",
                iconName: "location.circle",
                badgeColor: "cyan",
                points: 15,
                criteria: ["type": "distance", "max_km": 5],
                sortOrder: 7,
                isActive: true,
                isSecret: false,
                createdAt: now,
                isUnlocked: false,
                unlockedAt: nil
            ),
            Achievement(
                id: "8",
                name: "Fleet Commander",
                description: "Spot 10 different aircraft types",
                category: "milestone",
                iconName: "square.grid.3x3",
                badgeColor: "yellow",
                points: 25,
                criteria: ["type": "unique_aircraft_types", "count": 10],
                sortOrder: 8,
                isActive: true,
                isSecret: false,
                createdAt: now,
                isUnlocked: false,
                unlockedAt: nil
            )
        ]
    }
}