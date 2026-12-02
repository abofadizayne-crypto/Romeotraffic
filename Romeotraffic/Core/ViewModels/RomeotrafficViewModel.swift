import Foundation

@MainActor
final class RomeotrafficViewModel: ObservableObject {
    @Published var vessels: [Vessel] = []
    @Published var searchText = ""
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service: AISServiceProtocol

    init(service: AISServiceProtocol = MockAISService()) {
        self.service = service
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            vessels = try await service.fetchNearby(latitude: 36.8065, longitude: 10.1815, radiusNM: 500)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func search() async {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else {
            await load()
            return
        }
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        do {
            vessels = try await service.search(query: query)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
