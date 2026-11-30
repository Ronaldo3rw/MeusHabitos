import SwiftUI
import Combine

class SplashViewModel: ObservableObject {
    
    @Published var uiState: SplashUIState = .loading
    
    private var cancellableAuth: AnyCancellable?
    
    private let interactor: SplashInteractor
            
    init(interactor: SplashInteractor) {
        self.interactor = interactor
    }
    
    deinit {
        cancellableAuth?.cancel()
    }
    
    func onAppear() {
        cancellableAuth = interactor.fetchAuth()
            .delay(for: .seconds(2), scheduler: RunLoop.main)
            .receive(on: DispatchQueue.main)
            .sink { userAuth in
                // se o userAuth == nil -> Tela Login
                if userAuth == nil {
                    self.uiState = .goToSignInScreen
                    
                    // senao se userAuth != nil && expirou -> refresh token
                } else if (Date().timeIntervalSince1970 > Date().timeIntervalSince1970 + Double(userAuth!.expires)) {
                    // chama refresh tokem API
                    print("Token Expirou")
                    // senão -> Usuário autenticado -> tela principal
                } else {
                    self.uiState = .goToHomeScreen
                }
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
