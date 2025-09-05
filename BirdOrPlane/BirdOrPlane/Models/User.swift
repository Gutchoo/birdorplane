import Foundation

struct User: Codable, Identifiable {
    let id: String
    let email: String?
    let username: String?
    var displayName: String?
    var avatarURL: String?
    var favoriteAircraftType: String?
    var favoriteAirline: String?
    var onboardingCompleted: Bool = false
    var totalSpots: Int
    var uniqueAircraftTypes: Int
    var uniqueAirlines: Int
    let createdAt: Date?
    var updatedAt: Date?
    
    enum CodingKeys: String, CodingKey {
        case id
        case email
        case username
        case displayName = "display_name"
        case avatarURL = "avatar_url"
        case favoriteAircraftType = "favorite_aircraft_type"
        case favoriteAirline = "favorite_airline"
        case onboardingCompleted = "onboarding_completed"
        case totalSpots = "total_spots"
        case uniqueAircraftTypes = "unique_aircraft_types"
        case uniqueAirlines = "unique_airlines"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}