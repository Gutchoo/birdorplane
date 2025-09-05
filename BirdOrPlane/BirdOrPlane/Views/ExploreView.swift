import SwiftUI
import MapKit
import ARKit

struct ExploreView: View {
    @StateObject private var flightDataService = FlightDataService()
    @EnvironmentObject var locationManager: LocationManager
    @State private var showARView = false
    @State private var showSafetyWarning = !UserDefaults.standard.bool(forKey: "HasSeenARSafetyWarning")
    @State private var mapRegion = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
    )
    
    var body: some View {
        ZStack {
            MapView(region: $mapRegion, flights: flightDataService.nearbyFlights)
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                HStack {
                    Text("Bird or Plane")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Button(action: {
                        if showSafetyWarning {
                            showSafetyWarning = true
                        } else {
                            showARView = true
                        }
                    }) {
                        Image(systemName: "camera.viewfinder")
                            .font(.title2)
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Circle().fill(.ultraThinMaterial))
                    }
                }
                .padding()
                
                Spacer()
                
                if !flightDataService.nearbyFlights.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(flightDataService.nearbyFlights.prefix(5)) { flight in
                                FlightCard(flight: flight) {
                                    flightDataService.spotFlight(flight)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.bottom, 100)
                }
            }
        }
        .onAppear {
            locationManager.requestLocation()
            if let location = locationManager.currentLocation {
                mapRegion.center = location.coordinate
                flightDataService.fetchNearbyFlights(
                    latitude: location.coordinate.latitude,
                    longitude: location.coordinate.longitude
                )
            }
        }
        .sheet(isPresented: $showARView) {
            ARPlaneView()
        }
        .alert("AR Safety Warning", isPresented: $showSafetyWarning) {
            Button("I Understand") {
                UserDefaults.standard.set(true, forKey: "HasSeenARSafetyWarning")
                showARView = true
            }
        } message: {
            Text("Please be aware of your surroundings when using AR. Don't use AR while walking or driving. Stay safe!")
        }
    }
}

struct MapView: UIViewRepresentable {
    @Binding var region: MKCoordinateRegion
    let flights: [Flight]
    
    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.delegate = context.coordinator
        mapView.mapType = .standard
        mapView.showsUserLocation = true
        mapView.userTrackingMode = .follow
        
        // Apply dark style
        mapView.overrideUserInterfaceStyle = .dark
        
        return mapView
    }
    
    func updateUIView(_ mapView: MKMapView, context: Context) {
        mapView.setRegion(region, animated: true)
        
        // Update flight annotations
        mapView.removeAnnotations(mapView.annotations)
        let annotations = flights.map { flight in
            FlightAnnotation(flight: flight)
        }
        mapView.addAnnotations(annotations)
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, MKMapViewDelegate {
        var parent: MapView
        
        init(_ parent: MapView) {
            self.parent = parent
        }
        
        func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            guard let flightAnnotation = annotation as? FlightAnnotation else {
                return nil
            }
            
            let identifier = "FlightAnnotation"
            var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier)
            
            if annotationView == nil {
                annotationView = MKAnnotationView(annotation: annotation, reuseIdentifier: identifier)
                annotationView?.canShowCallout = true
            } else {
                annotationView?.annotation = annotation
            }
            
            // Create airplane icon
            let planeImage = UIImage(systemName: "airplane")?.withTintColor(.systemBlue, renderingMode: .alwaysOriginal)
            annotationView?.image = planeImage
            
            // Rotate based on heading
            annotationView?.transform = CGAffineTransform(rotationAngle: CGFloat(flightAnnotation.flight.heading) * .pi / 180)
            
            return annotationView
        }
    }
}

class FlightAnnotation: NSObject, MKAnnotation {
    let flight: Flight
    var coordinate: CLLocationCoordinate2D
    var title: String?
    var subtitle: String?
    
    init(flight: Flight) {
        self.flight = flight
        self.coordinate = CLLocationCoordinate2D(latitude: flight.latitude, longitude: flight.longitude)
        self.title = flight.callsign
        self.subtitle = "\(flight.altitudeFt) ft • \(flight.speedKmh) km/h"
        super.init()
    }
}

struct FlightCard: View {
    let flight: Flight
    let onSpot: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "airplane")
                    .foregroundColor(.blue)
                Text(flight.callsign)
                    .font(.headline)
                    .foregroundColor(.white)
            }
            
            Text("\(flight.altitudeFt) ft")
                .font(.caption)
                .foregroundColor(.gray)
            
            Text("\(flight.speedKmh) km/h")
                .font(.caption)
                .foregroundColor(.gray)
            
            Button(action: onSpot) {
                Text("Spot")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 6)
                    .background(Color.blue)
                    .cornerRadius(15)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
        )
        .frame(width: 150)
    }
}