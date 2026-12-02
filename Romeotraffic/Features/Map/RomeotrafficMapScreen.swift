import SwiftUI

struct RomeotrafficMapScreen: View {
    @ObservedObject var viewModel: RomeotrafficViewModel
    @State private var selectedVessel: Vessel?

    var body: some View {
        ZStack(alignment: .bottom) {
            MapView(vessels: viewModel.vessels) { vessel in
                selectedVessel = vessel
            }

            if viewModel.isLoading {
                ProgressView()
                    .padding()
                    .background(.ultraThickMaterial)
                    .clipShape(Capsule())
                    .padding(.bottom, 24)
            }

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundStyle(.red)
                    .padding(10)
                    .background(.ultraThickMaterial)
                    .clipShape(Capsule())
                    .padding(.bottom, 24)
            }
        }
        .navigationTitle("Romeotraffic")
        .searchable(text: $viewModel.searchText, prompt: "اسم السفينة أو MMSI")
        .onSubmit(of: .search) {
            Task { await viewModel.search() }
        }
        .task {
            await viewModel.load()
        }
        .sheet(item: $selectedVessel) { vessel in
            NavigationStack {
                VesselDetailView(vessel: vessel)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("تم") { selectedVessel = nil }
                        }
                    }
            }
            .presentationDetents([.medium, .large])
        }
    }
}
