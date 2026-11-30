import SwiftUI
import Combine

class SignInViewModel: ObservableObject {
    
    @Published var email = ""
    @Published var password = ""
    
    private var cancellable: AnyCancellable?
    private var cancellableRequest: AnyCancellable?
    
    private let publisher = PassthroughSubject<Bool, Never>()
    private let interactor: SignInInteractor
        
    @Published var uiState: SignInUIState = .none
    
    init(interactor: SignInInteractor) {
        self.interactor = interactor
        
        cancellable = publisher.sink { value in
            print("Usuário criado com sucesso!\nLevando para a Home!\(value)")
            
            if value {
                self.uiState = .goToHomeScreen
            }
        }
    }
    
    deinit {
        cancellable?.cancel()
        cancellableRequest?.cancel()
    }
    
    func login() {
        self.uiState = .loading
        
        cancellableRequest = interactor.login(loginRequest: SignInRequest(email: email,
                                                                          password: password))
        
        /* combine
         .sink retorna 2 instruções no completion -> ERROR(failure) ou FINISHED)
         - Failure - retorna o AppError da chamada posterior
         - Finished - termina de completar o observaval - verificou todas as mudanças de estado(success and failure)
        */
        .receive(on: DispatchQueue.main) // Todo callback será executado na Thread principal
        .sink { completion in
            
            
            switch completion {
            case .failure(let appError):
                self.uiState = SignInUIState.error(appError.message)
                break
            case .finished:
                break
            }
            
        } receiveValue: { success in
            // TODO: Grava o Token
            print("LOG SUCCESS --->>> \(success)")
            self.uiState = .goToHomeScreen
        }
    }
}

// MARK: - Router

extension SignInViewModel {
    func homeView() -> some View {
        return SignInViewRouter.makeHomeView()
    }
    
    func signUpView() -> some View {
        return SignInViewRouter.makeSignUpView(publisher: publisher)
    }
}
