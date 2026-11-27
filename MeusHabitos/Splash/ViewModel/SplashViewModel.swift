import SwiftUI
import Combine

class SplashViewModel: ObservableObject {
    
    @Published var uiState: SplashUIState = .loading
    
    func onAppear() {
        // chamada assincrona - muda estado da uiState
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            self.uiState = .goToSignInScreen
        }
    }
}

// MARK: - Router

extension SplashViewModel {
    
    func goToSignUpView() -> some View {
        return SplashViewRouter.makeSignUpView()
    }
    
    func goToSignInView() -> some View {
        return SplashViewRouter.makeSignInView()
    }
    
    func goToHomeView() -> some View {
        return SplashViewRouter.makeHomeView()
    }
}
