import Foundation

struct Spot: Codable, Identifiable {
    let id: String
    let userId: String
    let flightNumber: String?
    let airlineName: String?
    let aircraftType: String?
    let registration: String?
    let originAirport: String?
    let destinationAirport: String?
    let altitudeFt: Int?
    let speedKmh: Int?
    let heading: Int?
    let latitude: Double
    let longitude: Double
    let userLatitude: Double?
    let userLongitude: Double?
    let distanceKm: Double?
    let spotMethod: String
    let spottedAt: Date
    let createdAt: Date?
    
    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case flightNumber = "flight_number"
        case airlineName = "airline_name"
        case aircraftType = "aircraft_type"
        case registration
        case originAirport = "origin_airport"
        case destinationAirport = "destination_airport"
        case altitudeFt = "altitude_ft"
        case speedKmh = "speed_kmh"
        case heading
        case latitude
        case longitude
        case userLatitude = "user_latitude"
        case userLongitude = "user_longitude"
        case distanceKm = "distance_km"
        case spotMethod = "spot_method"
        case spottedAt = "spotted_at"
        case createdAt = "created_at"
    }
    
    // Mock data for development
    static func mockSpots() -> [Spot] {
        let now = Date()
        let calendar = Calendar.current
        
        return [
            Spot(
                id: "1",
                userId: "user1",
                flightNumber: "AA123",
                airlineName: "American Airlines",
                aircraftType: "Boeing 737-800",
                registration: "N12345",
                originAirport: "SFO",
                destinationAirport: "LAX",
                altitudeFt: 35000,
                speedKmh: 850,
                heading: 180,
                latitude: 37.7749,
                longitude: -122.4194,
                userLatitude: 37.7649,
                userLongitude: -122.4294,
                distanceKm: 12.5,
                spotMethod: "ar",
                spottedAt: now,
                createdAt: now
            ),
            Spot(
                id: "2",
                userId: "user1",
                flightNumber: "UA456",
                airlineName: "United Airlines",
                aircraftType: "Airbus A320",
                registration: "N67890",
                originAirport: "LAX",
                destinationAirport: "JFK",
                altitudeFt: 38000,
                speedKmh: 900,
                heading: 90,
                latitude: 37.7849,
                longitude: -122.4094,
                userLatitude: 37.7649,
                userLongitude: -122.4294,
                distanceKm: 15.3,
                spotMethod: "map",
                spottedAt: calendar.date(byAdding: .hour, value: -2, to: now)!,
                createdAt: calendar.date(byAdding: .hour, value: -2, to: now)!
            ),
            Spot(
                id: "3",
                userId: "user1",
                flightNumber: "DL789",
                airlineName: "Delta Air Lines",
                aircraftType: "Boeing 777-300ER",
                registration: "N11111",
                originAirport: "SFO",
                destinationAirport: "NRT",
                altitudeFt: 41000,
                speedKmh: 920,
                heading: 270,
                latitude: 37.7949,
                longitude: -122.3994,
                userLatitude: 37.7649,
                userLongitude: -122.4294,
                distanceKm: 8.7,
                spotMethod: "ar",
                spottedAt: calendar.date(byAdding: .day, value: -1, to: now)!,
                createdAt: calendar.date(byAdding: .day, value: -1, to: now)!
            )
        ]
    }
}