import SwiftUI
import ARKit
import SceneKit
import CoreLocation

struct ARPlaneView: UIViewRepresentable {
    @StateObject private var flightDataService = FlightDataService()
    @EnvironmentObject var locationManager: LocationManager
    
    func makeUIView(context: Context) -> ARSCNView {
        let sceneView = ARSCNView()
        sceneView.delegate = context.coordinator
        sceneView.session.delegate = context.coordinator
        sceneView.autoenablesDefaultLighting = true
        
        // Configure AR session
        let configuration = ARWorldTrackingConfiguration()
        configuration.worldAlignment = .gravityAndHeading
        sceneView.session.run(configuration)
        
        context.coordinator.sceneView = sceneView
        context.coordinator.flightDataService = flightDataService
        context.coordinator.locationManager = locationManager
        
        return sceneView
    }
    
    func updateUIView(_ sceneView: ARSCNView, context: Context) {
        context.coordinator.updateFlightNodes()
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    class Coordinator: NSObject, ARSCNViewDelegate, ARSessionDelegate {
        weak var sceneView: ARSCNView?
        var flightDataService: FlightDataService?
        var locationManager: LocationManager?
        private var flightNodes: [String: SCNNode] = [:]
        private var updateTimer: Timer?
        
        override init() {
            super.init()
            startUpdateTimer()
        }
        
        deinit {
            updateTimer?.invalidate()
        }
        
        func startUpdateTimer() {
            updateTimer = Timer.scheduledTimer(withTimeInterval: 5.0, repeats: true) { _ in
                self.fetchAndUpdateFlights()
            }
            fetchAndUpdateFlights()
        }
        
        func fetchAndUpdateFlights() {
            guard let location = locationManager?.currentLocation else { return }
            
            flightDataService?.fetchNearbyFlights(
                latitude: location.coordinate.latitude,
                longitude: location.coordinate.longitude
            )
        }
        
        func updateFlightNodes() {
            guard let sceneView = sceneView,
                  let flights = flightDataService?.nearbyFlights,
                  let userLocation = locationManager?.currentLocation else { return }
            
            // Remove old nodes
            for (id, node) in flightNodes {
                if !flights.contains(where: { $0.id == id }) {
                    node.removeFromParentNode()
                    flightNodes.removeValue(forKey: id)
                }
            }
            
            // Add or update flight nodes
            for flight in flights {
                let flightLocation = CLLocation(
                    latitude: flight.latitude,
                    longitude: flight.longitude
                )
                
                let distance = userLocation.distance(from: flightLocation)
                let bearing = calculateBearing(from: userLocation, to: flightLocation)
                
                // Calculate position in AR space
                let x = Float(sin(bearing * .pi / 180) * distance / 100)
                let y = Float(flight.altitudeFt) / 3280.84 // Convert feet to meters, then scale
                let z = Float(-cos(bearing * .pi / 180) * distance / 100)
                
                if let existingNode = flightNodes[flight.id] {
                    // Update position
                    existingNode.position = SCNVector3(x, y, z)
                } else {
                    // Create new node
                    let node = createFlightNode(for: flight)
                    node.position = SCNVector3(x, y, z)
                    sceneView.scene.rootNode.addChildNode(node)
                    flightNodes[flight.id] = node
                }
            }
        }
        
        func createFlightNode(for flight: Flight) -> SCNNode {
            let node = SCNNode()
            
            // Create airplane model
            let planeGeometry = SCNSphere(radius: 0.5)
            planeGeometry.firstMaterial?.diffuse.contents = UIColor.systemBlue
            let planeNode = SCNNode(geometry: planeGeometry)
            node.addChildNode(planeNode)
            
            // Create text label
            let text = SCNText(string: flight.callsign, extrusionDepth: 0.1)
            text.font = UIFont.systemFont(ofSize: 1)
            text.firstMaterial?.diffuse.contents = UIColor.white
            let textNode = SCNNode(geometry: text)
            textNode.position = SCNVector3(0, 1, 0)
            textNode.scale = SCNVector3(0.1, 0.1, 0.1)
            node.addChildNode(textNode)
            
            // Add billboard constraint to always face camera
            let constraint = SCNBillboardConstraint()
            constraint.freeAxes = .Y
            textNode.constraints = [constraint]
            
            return node
        }
        
        func calculateBearing(from: CLLocation, to: CLLocation) -> Double {
            let lat1 = from.coordinate.latitude * .pi / 180
            let lat2 = to.coordinate.latitude * .pi / 180
            let deltaLon = (to.coordinate.longitude - from.coordinate.longitude) * .pi / 180
            
            let x = sin(deltaLon) * cos(lat2)
            let y = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(deltaLon)
            
            var bearing = atan2(x, y) * 180 / .pi
            if bearing < 0 {
                bearing += 360
            }
            
            return bearing
        }
    }
}