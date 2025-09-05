import Foundation

class SpotsService: ObservableObject {
    @Published var spots: [Spot] = []
    @Published var totalSpots: Int = 0
    @Published var uniqueAirlines: Int = 0
    @Published var uniqueAircraftTypes: Int = 0
    @Published var isLoading = false
    
    func fetchUserSpots() {
        isLoading = true
        
        // This is a placeholder - implement actual Supabase integration
        // For now, using mock data
        Task {
            await MainActor.run {
                self.spots = Spot.mockSpots()
                self.totalSpots = spots.count
                self.uniqueAirlines = Set(spots.compactMap { $0.airlineName }).count
                self.uniqueAircraftTypes = Set(spots.compactMap { $0.aircraftType }).count
                self.isLoading = false
            }
        }
    }
    
    func addSpot(flight: Flight, method: String) async throws {
        // Save spot to Supabase
        // This is a placeholder implementation
        let newSpot = Spot(
            id: UUID().uuidString,
            userId: "current-user-id",
            flightNumber: flight.callsign,
            airlineName: flight.airline,
            aircraftType: flight.aircraftType,
            registration: flight.registration,
            originAirport: flight.origin,
            destinationAirport: flight.destination,
            altitudeFt: flight.altitudeFt,
            speedKmh: flight.speedKmh,
            heading: flight.heading,
            latitude: flight.latitude,
            longitude: flight.longitude,
            spotMethod: method,
            spottedAt: Date()
        )
        
        await MainActor.run {
            self.spots.insert(newSpot, at: 0)
            self.totalSpots += 1
        }
    }
}