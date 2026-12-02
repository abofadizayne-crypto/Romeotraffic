import Foundation

protocol AISServiceProtocol {
    func search(query: String) async throws -> [Vessel]
    func fetchNearby(latitude: Double, longitude: Double, radiusNM: Double) async throws -> [Vessel]
}

enum AISServiceError: LocalizedError {
    case providerUnavailable

    var errorDescription: String? {
        switch self {
        case .providerUnavailable:
            return "خدمة AIS غير متصلة حالياً"
        }
    }
}

/// Local development provider. Replace only the implementation of AISServiceProtocol.
final class MockAISService: AISServiceProtocol {
    func search(query: String) async throws -> [Vessel] {
        let all = Self.sampleVessels
        let normalized = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !normalized.isEmpty else { return all }
        return all.filter {
            $0.name.lowercased().contains(normalized) ||
            $0.mmsi.contains(normalized)
        }
    }

    func fetchNearby(latitude: Double, longitude: Double, radiusNM: Double) async throws -> [Vessel] {
        Self.sampleVessels
    }

    private static let sampleVessels = [
        Vessel(id: "1", name: "Mediterranean Star", mmsi: "636019000", latitude: 36.8065, longitude: 10.1815, speedKnots: 12.4, courseDegrees: 82, headingDegrees: 80, vesselType: "Cargo", lastUpdate: Date()),
        Vessel(id: "2", name: "Romeo Voyager", mmsi: "257012340", latitude: 41.9028, longitude: 12.4964, speedKnots: 8.7, courseDegrees: 145, headingDegrees: 142, vesselType: "Passenger", lastUpdate: Date().addingTimeInterval(-90)),
        Vessel(id: "3", name: "Blue Gulf", mmsi: "370123450", latitude: 25.2048, longitude: 55.2708, speedKnots: 14.1, courseDegrees: 18, headingDegrees: 20, vesselType: "Tanker", lastUpdate: Date().addingTimeInterval(-240))
    ]
}
