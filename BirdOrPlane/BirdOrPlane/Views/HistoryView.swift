import SwiftUI

struct HistoryView: View {
    @StateObject private var spotsService = SpotsService()
    @State private var selectedTimeFilter = TimeFilter.all
    
    enum TimeFilter: String, CaseIterable {
        case today = "Today"
        case week = "This Week"
        case month = "This Month"
        case all = "All Time"
    }
    
    var body: some View {
        NavigationView {
            VStack {
                // Stats Card
                VStack(spacing: 16) {
                    Text("Your Stats")
                        .font(.headline)
                        .foregroundColor(.gray)
                    
                    HStack(spacing: 30) {
                        StatItem(value: "\(spotsService.totalSpots)", label: "Total Spots")
                        StatItem(value: "\(spotsService.uniqueAirlines)", label: "Airlines")
                        StatItem(value: "\(spotsService.uniqueAircraftTypes)", label: "Aircraft")
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(.ultraThinMaterial)
                )
                .padding()
                
                // Filter
                Picker("Time Filter", selection: $selectedTimeFilter) {
                    ForEach(TimeFilter.allCases, id: \.self) { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)
                
                // History List
                List {
                    ForEach(filteredSpots) { spot in
                        SpotRow(spot: spot)
                    }
                }
                .listStyle(PlainListStyle())
            }
            .navigationTitle("History")
            .navigationBarTitleDisplayMode(.large)
        }
        .onAppear {
            spotsService.fetchUserSpots()
        }
    }
    
    var filteredSpots: [Spot] {
        let now = Date()
        let calendar = Calendar.current
        
        switch selectedTimeFilter {
        case .today:
            return spotsService.spots.filter {
                calendar.isDateInToday($0.spottedAt)
            }
        case .week:
            guard let weekAgo = calendar.date(byAdding: .weekOfYear, value: -1, to: now) else {
                return spotsService.spots
            }
            return spotsService.spots.filter { $0.spottedAt >= weekAgo }
        case .month:
            guard let monthAgo = calendar.date(byAdding: .month, value: -1, to: now) else {
                return spotsService.spots
            }
            return spotsService.spots.filter { $0.spottedAt >= monthAgo }
        case .all:
            return spotsService.spots
        }
    }
}

struct StatItem: View {
    let value: String
    let label: String
    
    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
            Text(label)
                .font(.caption)
                .foregroundColor(.gray)
        }
    }
}

struct SpotRow: View {
    let spot: Spot
    
    var body: some View {
        HStack {
            Image(systemName: spot.spotMethod == "ar" ? "camera.viewfinder" : "map")
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(spot.flightNumber ?? "Unknown Flight")
                    .font(.headline)
                
                HStack {
                    if let airline = spot.airlineName {
                        Text(airline)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    
                    if let aircraft = spot.aircraftType {
                        Text("• \(aircraft)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                
                HStack {
                    if let origin = spot.originAirport, let dest = spot.destinationAirport {
                        Text("\(origin) → \(dest)")
                            .font(.caption)
                            .foregroundColor(.blue)
                    }
                    
                    Spacer()
                    
                    Text(spot.spottedAt.formatted(date: .abbreviated, time: .shortened))
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
            
            Spacer()
        }
        .padding(.vertical, 8)
    }
}