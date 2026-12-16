import SwiftUI

@main
struct MeusHabitos: App {
    var body: some Scene {
        WindowGroup {
            SplashView(viewModel: SplashViewModel(interactor: SplashInteractor()))
            
//            SDUIHomeView()
            
//            let viewModel = HabitViewModel()
//            HabitView(viewModel: viewModel)
            
//            let viewModel = HabitCardViewModel()
//            HabitCardView(viewModel: viewModel)
            
//            let viewModel = SignInViewModel(interactor: SignInInteractor())
//            SignInView(viewModel: viewModel)
        }
    }
}
