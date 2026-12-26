import SwiftUI

@main
struct MyGrimoireApp: App {
    @StateObject private var viewModel = AssessmentViewModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(viewModel)
                .preferredColorScheme(.dark)
        }
    }
}
