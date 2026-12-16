import SwiftUI
import DesignSystem

struct SignInView: View {
    
    @ObservedObject var viewModel: SignInViewModel
    
    @State var action: Int? = 0
    @State var navigationHidden = true
    
    var body: some View {
        ZStack {
            if case SignInUIState.goToHomeScreen = viewModel.uiState {
                viewModel.homeView()
            } else {
                NavigationView {
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .center, spacing: 16) {
                            Spacer(minLength: 36)
                            VStack(alignment: .center, spacing: 8) {
                                imageLogo
                                titleText
                                
                                emailField
                                passwordField
                                enterButton
                                
                                registerLink
                                // TODO: Create ResetPasswordView
                                resetPassword
                                
                                copyrightText
                            }
                        }
                        
                        if case SignInUIState.error(let value) = viewModel.uiState {
                            Text("")
                                .alert(isPresented: .constant(true)) {
                                    Alert(title: Text("Meus Hábitos"),
                                          message: Text(value),
                                          dismissButton: .default(Text("Ok")) {
                                        // TODO: Faz alguma coisa
                                    })
                                }
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding(.horizontal, 16)
                    .navigationBarTitle("Login", displayMode: .inline)
                    .navigationBarHidden(navigationHidden)
                }
                .navigationBarBackButtonHidden()
                .onAppear {
                    self.navigationHidden = true
                }
                .onDisappear {
                    self.navigationHidden = false
                }
            }
        }
    }
}

// MARK: - Layout
extension SignInView {
    var imageLogo: some View {
        Image("logo")
            .resizable()
            .scaledToFit()
            .padding(.horizontal, 2)
            .frame(width: 200, height: 200)
    }
    
    var titleText: some View {
        Text("Login")
            .foregroundColor(.green)
            .font(Font.system(.title).bold())
            .padding(.bottom, 8)
            .padding(.top, 16)
    }
    
    var emailField: some View {
        EditTextView(text: $viewModel.email,
                     placeholder: "Digite seu e-mail",
                     keyboard: .emailAddress,
                     error: "E-mail inválido!",
                     failure: !viewModel.email.isEmail())
        
    }
    
    var passwordField: some View {
        EditTextView(text: $viewModel.password,
                     placeholder: "Digite sua senha",
                     keyboard: .default,
                     error: "A senha deve ter mais de 8 caracteres",
                     failure: viewModel.password.count < 8,
                     isSecure: true)
    }
    
    var enterButton: some View {
//        LoadingButtonView(action: {
//            viewModel.login()
//        }, text: "Entrar",
//        showProgress: self.viewModel.uiState == SignInUIState.loading,
//        disable: !viewModel.email.isEmail() || viewModel.password.count < 8)
        
        
        DSButtonView(action: {
            viewModel.login()
        }, text: "Entrar",
                 showProgress: self.viewModel.uiState == SignInUIState.loading,
                 disable: !viewModel.email.isEmail() || viewModel.password.count < 8)
        
        
        
        
        
    }
    
    var copyrightText: some View {
        Text("Copyright @3RW")
            .foregroundColor(.gray)
            .font(Font.system(size: 16).bold())
            .padding(.top, 200)
    }
    
    var registerLink: some View {
        VStack {
            Text("Ainda não tem cadastro?")
                .foregroundColor(.gray)
                .padding(.top,48)
            ZStack {
                NavigationLink {
                    viewModel.signUpView()
                } label: {
                    Text("Realize seu cadastro clicando aqui")
                }
            }
        }
    }
    
    var resetPassword: some View {
        VStack {
            Text("Não Lembra sua Senha?")
                .foregroundColor(.gray)
                .padding(.top,48)
            ZStack {
                NavigationLink {
                    // TODO: Create ResetPasswordView
                } label: {
                    Text("Clique aqui para recuperar sua senha")
                }
            }
        }
    }
}

// MARK: - PREFVIEW
#Preview("Light") {
    VStack {
        let viewModel = SignInViewModel(interactor: SignInInteractor())
        SignInView(viewModel: viewModel)
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        let viewModel = SignInViewModel(interactor: SignInInteractor())
        SignInView(viewModel: viewModel)
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.dark)
}
