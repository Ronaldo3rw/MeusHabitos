import SwiftUI
import Combine

class SignUpViewModel: ObservableObject {
    
    @Published var fullName = ""
    @Published var email = ""
    @Published var password = ""
    @Published var document = ""
    @Published var phone = ""
    @Published var birthday = ""
    @Published var gender = Gender.male
    
    var publisher: PassthroughSubject<Bool, Never>!
    
    // Combine
    private var cancellableSignUp: AnyCancellable?
    private var cancellableSignIn: AnyCancellable?
    
    @Published var uiState: SignUpUIState = .none
    
    private let interactor: SignUpInteractor
    
    init(interactor: SignUpInteractor) {
        self.interactor = interactor
    }
    
    deinit {
        cancellableSignUp?.cancel()
        cancellableSignIn?.cancel()
    }
    
    func signUp() {
        self.uiState = .loading
        
        // Pega a String no input -> dd/MM/yyyy -> date
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "dd/MM/yyyy"
        
        let dateFormatted = formatter.date(from: birthday)
        
        // Valida a Data
        guard let dateFormatted = dateFormatted else {
            self.uiState = .error("Data inválida: \(birthday)")
            return
        }
        
        // Date -> yyyy-mm-dd - String -> Formato do servidor
        formatter.dateFormat = "yyyy-MM-dd"
        let birthday = formatter.string(from: dateFormatted)
        
        let signUpRequest = SignUpRequest(fullName: fullName,
                                          email: email,
                                          document: document,
                                          phone: phone,
                                          gender: gender.index,
                                          birthday: birthday,
                                          password: password)
        
        cancellableSignUp = interactor.postUser(signUpRequest: signUpRequest)
            .receive(on: DispatchQueue.main)
            .sink { completion in
                // ERROR AND FINISHED
                switch completion {
                case .failure(let appError):
                    self.uiState = .error(appError.message)
                    break
                case .finished:
                    break
                }
                
            } receiveValue: { created in
                if created {
                    self.cancellableSignIn = self.interactor.login(signInRequest: SignInRequest(email: self.email,
                                                                                                password: self.password))
                    .receive(on: DispatchQueue.main)
                    .sink { completion in
                        
                        switch completion {
                        case .failure(let appError):
                            self.uiState = .error(appError.message)
                            break
                        case .finished:
                            break
                        }
                    } receiveValue: { success in
                        print("LOG CREATED --->>> \(created)")
                        
                        let auth = UserAuth(idToken: success.accessToken,
                                            refreshToken: success.refreshToken,
                                            expires: Date().timeIntervalSince1970 + Double(success.expires),
                                            tokenType: success.tokenType)
                        self.interactor.inserAuth(userAuth: auth)
                        self.publisher.send(created)
                        self.uiState = .success
                    }
                }
            }
    }
}

// MARK: - ROUTER

extension SignUpViewModel {
    func homeView() -> some View {
        return SignUpViewRouter.makeHomeView()
    }
}
