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
    
    @Published var uiState: SignUpUIState = .none
    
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

        // Main thread
        WebService.postUser(request: SignUpRequest(fullName: fullName,
                                                   email: email,
                                                   document: document,
                                                   phone: phone,
                                                   gender: gender.index,
                                                   birthday: birthday,
                                                   password: password)) { (successResponse, errorResponse) in
            // Non Main Thread
            if let error = errorResponse {
                // Delega para Main Thread
                DispatchQueue.main.async {
                    self.uiState = .error(error.detail)
                }
            }
            
            if let success = successResponse {
//                WebService.login(request: SignInRequest(email: self.email,
//                                                        password: self.password)) { (successResponse, errorResponse) in
//                    if let errorSignIn = errorResponse {
//                        DispatchQueue.main.async {
//                            self.uiState = .error(errorSignIn.detail.message)
//                        }
//                    }
//                    
//                    if let successSignIn = successResponse {
//                        DispatchQueue.main.async {
//                            print(successSignIn)
//                            self.publisher.send(success)
//                            self.uiState = .success
//                        }
//                    }
//                }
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
