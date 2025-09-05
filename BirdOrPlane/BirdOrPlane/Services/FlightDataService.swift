import Foundation
import CoreLocation

class FlightDataService: ObservableObject {
    @Published var nearbyFlights: [Flight] = []
    @Published var isLoading = false
    @Published var error: Error?
    
    private let baseURL = "https://alzscvskrkhuavbunvcv.supabase.co/functions/v1"
    
    func fetchNearbyFlights(latitude: Double, longitude: Double, radius: Double = 50) {
        isLoading = true
        error = nil
        
        Task {
            do {
                let url = URL(string: "\(baseURL)/fetch-nearby-flights")!
                var request = URLRequest(url: url)
                request.httpMethod = "POST"
                request.setValue("application/json", forHTTPHeaderField: "Content-Type")
                
                let body = [
                    "latitude": latitude,
                    "longitude": longitude,
                    "radius": radius
                ]
                
                request.httpBody = try JSONSerialization.data(withJSONObject: body)
                
                let (data, _) = try await URLSession.shared.data(for: request)
                let response = try JSONDecoder().decode(FlightResponse.self, from: data)
                
                await MainActor.run {
                    self.nearbyFlights = response.flights
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.error = error
                    self.isLoading = false
                    print("Error fetching flights: \(error)")
                }
            }
        }
    }
    
    func spotFlight(_ flight: Flight) {
        // Save the spot to Supabase
        Task {
            do {
                // This would integrate with Supabase to save the spot
                print("Spotting flight: \(flight.callsign)")
                
                // Check achievements after spotting
                await checkAchievements(for: flight)
            } catch {
                print("Error spotting flight: \(error)")
            }
        }
    }
    
    private func checkAchievements(for flight: Flight) async {
        // Call the check-achievements Edge Function
        // This is a placeholder - implement actual Supabase integration
        print("Checking achievements for flight: \(flight.callsign)")
    }
}

struct FlightResponse: Codable {
    let flights: [Flight]
    let count: Int
    let timestamp: String
    let source: String
}