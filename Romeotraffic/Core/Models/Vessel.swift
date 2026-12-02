import Foundation

struct Vessel: Identifiable, Equatable {
    let id: String
    let name: String
    let mmsi: String
    let latitude: Double
    let longitude: Double
    let speedKnots: Double?
    let courseDegrees: Double?
    let headingDegrees: Double?
    let vesselType: String?
    let lastUpdate: Date

    var coordinateText: String {
        String(format: "%.5f, %.5f", latitude, longitude)
    }
}
