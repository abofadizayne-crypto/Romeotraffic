import Foundation

protocol AISServiceProtocol {
    func search(query: String) async throws -> [Vessel]
    func fetchNearby(latitude: Double, longitude: Double, radiusNM: Double) async throws -> [Vessel]
}

/// Local-only sample provider. These positions are illustrative and are not live AIS data.
final class MockAISService: AISServiceProtocol {
    func search(query: String) async throws -> [Vessel] {
        let normalized = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !normalized.isEmpty else { return Self.samples }
        return Self.samples.filter {
            $0.name.lowercased().contains(normalized) || $0.mmsi.contains(normalized)
        }
    }

    func fetchNearby(latitude: Double, longitude: Double, radiusNM: Double) async throws -> [Vessel] {
        Self.samples
    }

    private static let samples = [
        Vessel(id: "sample-1", name: "Mediterranean Star", mmsi: "636019000", latitude: 36.8065, longitude: 10.1815, speedKnots: 12.4, courseDegrees: 82, headingDegrees: 80, vesselType: "Cargo", lastUpdate: Date()),
        Vessel(id: "sample-2", name: "Romeo Voyager", mmsi: "257012340", latitude: 41.9028, longitude: 12.4964, speedKnots: 8.7, courseDegrees: 145, headingDegrees: 142, vesselType: "Passenger", lastUpdate: Date().addingTimeInterval(-90)),
        Vessel(id: "sample-3", name: "Blue Gulf", mmsi: "370123450", latitude: 25.2048, longitude: 55.2708, speedKnots: 14.1, courseDegrees: 18, headingDegrees: 20, vesselType: "Tanker", lastUpdate: Date().addingTimeInterval(-240))
    ]
}
