import SwiftUI

@main
struct PorchApp: App {
    @State private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            if appState.isOnboarding {
                OnboardingView(appState: appState)
            } else {
                RootView(appState: appState)
            }
        }
    }
}
