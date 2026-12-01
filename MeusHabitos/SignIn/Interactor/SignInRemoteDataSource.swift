import Foundation
import Combine

class SignInRemoteDataSource {
    
    // Singleton -> apenas um objeto vivo dentro da aplicação
    
    static var shared: SignInRemoteDataSource = SignInRemoteDataSource()
    
    private init() { }
    
    // Combine -> Future sempre vai esperar dois tipos, o Sucesso, e o Erro
    func login(request: SignInRequest) -> Future<SignInResponse, AppError> {
        
        return Future<SignInResponse, AppError> { promise in
        
            WebService.call(path: .login, method: .post, params: [
                URLQueryItem(name: "username", value: request.email),
                URLQueryItem(name: "password", value: request.password)
            ]) { result in
                switch result {
                case .failure(let error, let data):
                    if let data = data {
                        if error == .unauthorized {
                            let decoder = JSONDecoder()
                            let response = try? decoder.decode(SignInErrorResponse.self, from: data)
                            // Combine
                            promise(.failure(AppError.response(message: response?.detail.message ?? "Erro desconhecido no servidor!")))
                        }
                    }
                    break
                case .success(let data):
                    let decoder = JSONDecoder()
                    let response = try? decoder.decode(SignInResponse.self, from: data)
                    
                    guard let response = response else {
                        print("Log: Error parser \(String(data: data, encoding: .utf8)!)")
                        return
                    }
                    // Combine
                    promise(.success(response))
                    
                    break
                }
            }
        }
    }
    
}
