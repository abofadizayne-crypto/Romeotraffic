import SwiftUI

struct RomeotrafficMapScreen: View {
    @ObservedObject var viewModel: RomeotrafficViewModel
    @State private var selectedVessel: Vessel?

    var body: some View {
        ZStack(alignment: .top) {
            MapView(vessels: viewModel.vessels) { vessel in
                selectedVessel = vessel
            }

            HStack(spacing: 8) {
                Circle().fill(.orange).frame(width: 8, height: 8)
                Text("وضع تجريبي · بيانات غير مباشرة")
                    .font(.caption.weight(.semibold))
                Spacer()
                if viewModel.isLoading { ProgressView().controlSize(.small) }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(.regularMaterial, in: Capsule())
            .padding(.horizontal)
            .padding(.top, 8)
        }
        .navigationTitle("Romeotraffic")
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $viewModel.searchText, prompt: "اسم السفينة أو MMSI")
        .onSubmit(of: .search) { Task { await viewModel.search() } }
        .task { await viewModel.load() }
        .alert("تعذر تحميل بيانات السفن", isPresented: Binding(
            get: { viewModel.errorMessage != nil },
            set: { if !$0 { viewModel.errorMessage = nil } }
        )) {
            Button("حسناً", role: .cancel) { viewModel.errorMessage = nil }
        } message: {
            Text(viewModel.errorMessage ?? "يرجى المحاولة لاحقاً")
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
