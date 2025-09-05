import Foundation

struct Flight: Codable, Identifiable {
    let id: String
    let callsign: String
    let latitude: Double
    let longitude: Double
    let altitudeFt: Int
    let speedKmh: Int
    let heading: Int
    var aircraftType: String?
    var airline: String?
    var origin: String?
    var destination: String?
    var registration: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case callsign
        case latitude
        case longitude
        case altitudeFt = "altitude_ft"
        case speedKmh = "speed_kmh"
        case heading
        case aircraftType = "aircraft_type"
        case airline
        case origin
        case destination
        case registration
    }
    
    // Mock data for development
    static func mockFlights() -> [Flight] {
        return [
            Flight(
                id: "1",
                callsign: "AAL123",
                latitude: 37.7749,
                longitude: -122.4194,
                altitudeFt: 35000,
                speedKmh: 850,
                heading: 90,
                aircraftType: "B738",
                airline: "American Airlines",
                origin: "SFO",
                destination: "LAX",
                registration: "N12345"
            ),
            Flight(
                id: "2",
                callsign: "UAL456",
                latitude: 37.7849,
                longitude: -122.4094,
                altitudeFt: 32000,
                speedKmh: 820,
                heading: 180,
                aircraftType: "A320",
                airline: "United Airlines",
                origin: "LAX",
                destination: "SFO",
                registration: "N67890"
            )
        ]
    }
}