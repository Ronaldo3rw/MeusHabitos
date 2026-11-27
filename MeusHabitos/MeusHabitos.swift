import SwiftUI

@main
struct MeusHabitos: App {
    var body: some Scene {
        WindowGroup {
            SplashView(viewModel: SplashViewModel())
//            SDUIHomeView()
        }
    }
}
