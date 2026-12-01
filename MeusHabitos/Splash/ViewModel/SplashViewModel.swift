import SwiftUI
import Combine

class SplashViewModel: ObservableObject {
    
    @Published var uiState: SplashUIState = .loading
    
    private var cancellableAuth: AnyCancellable?
    private var cancellableRefresh: AnyCancellable?
    
    private let interactor: SplashInteractor
            
    init(interactor: SplashInteractor) {
        self.interactor = interactor
    }
    
    deinit {
        cancellableAuth?.cancel()
        cancellableRefresh?.cancel()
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
                } else if (Date().timeIntervalSince1970 + Double(5000) > Double(userAuth!.expires)) {
                    // chama refresh tokem API
                    print("Token Expirou")
                    let request = RefreshRequest(token: userAuth!.refreshToken)
                    self.cancellableRefresh = self.interactor.refreshToken(refreshRequest: request)
                        .receive(on: DispatchQueue.main)
                        .sink(receiveCompletion: { completion in
                            switch completion {
                            case .failure(_):
                                self.uiState = .goToSignInScreen
                                break
                            default:
                                break
                            }
                        }, receiveValue: { success in
                                let auth = UserAuth(idToken: success.accessToken,
                                                    refreshToken: success.refreshToken,
                                                    expires: Date().timeIntervalSince1970 + Double(success.expires),
                                                    tokenType: success.tokenType)
                                self.interactor.insertAuth(userAuth: auth)
                                self.uiState = .goToHomeScreen
                        })
                } else {
                    // senão -> Usuário autenticado -> tela principal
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
