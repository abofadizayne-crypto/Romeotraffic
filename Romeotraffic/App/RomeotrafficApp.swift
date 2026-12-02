import SwiftUI

@main
struct RomeotrafficApp: App {
    @StateObject private var viewModel = RomeotrafficViewModel()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                RomeotrafficMapScreen(viewModel: viewModel)
            }
        }
    }
}
