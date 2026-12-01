import SwiftUI

enum SplashViewRouter {
    
    static func makeSignUpView() -> some View {
        let viewModel = SignUpViewModel(interactor: SignUpInteractor())
        return SignUpView(viewModel: viewModel)
    }
    
    static func makeSignInView() -> some View {
        let viewModel = SignInViewModel(interactor: SignInInteractor())
        return SignInView(viewModel: viewModel)
    }
    
    static func makeHomeView() -> some View {
        let viewModel = HomeViewModel()
        return HomeView(viewModel: viewModel)
    }
}
