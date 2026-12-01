import SwiftUI

struct SignUpView: View {
    
    @ObservedObject var viewModel: SignUpViewModel

    var body: some View {
        ZStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .center) {
                    VStack(alignment: .leading, spacing: 20) {
                        TitleText
                        fullNameField
                        emailField
                        passwordField
                        documentField
                        phoneField
                        birthdayField
                        genderField
                        saveButton
                    }
                    Spacer()
                }.padding(.horizontal, 8)
            }.padding()
            
            if case SignUpUIState.error(let value) = viewModel.uiState {
                Text("")
                    .alert(isPresented: .constant(true)) {
                        Alert(title: Text("Meus Hábitos"),
                              message: Text(value),
                              dismissButton: .default(Text("Ok")){
                            // Faz alguma coisa
                        })
                    }
            }
        }
    }
    
}

extension SignUpView {
    var TitleText: some View {
        Text("Cadastro")
            .foregroundColor(.green)
            .font(.system(.title).bold())
            .padding(.bottom, 8)
    }
    
    var fullNameField: some View {
        EditTextView(text: $viewModel.fullName,
                     placeholder: "Digite seu nome completo *",
                     keyboard: .default,
                     error: "Digite seu nome completo",
                     failure: viewModel.fullName.count < 3)
    }
    
    var emailField: some View {
        EditTextView(text: $viewModel.email,
                     placeholder: "Digite seu e-mail *",
                     keyboard: .emailAddress,
                     error: "E-mail inválido",
                     failure: !viewModel.email.isEmail())
    }
    
    var passwordField: some View {
        EditTextView(text: $viewModel.password,
                     placeholder: "Digite a senha *",
                     keyboard: .default,
                     error: "A senha deve ter mais de 8 caracteres",
                     failure: viewModel.password.count < 8,
                     isSecure: true)
    }
    
    var documentField: some View {
        EditTextView(text: $viewModel.document,
                     placeholder: "Digite seu CPF *",
                     keyboard: .numberPad,
                     error: "CPF inválido",
                     failure: viewModel.document.count < 11)
        // TODO: mask
        // TODO: isDisable
    }
    
    var phoneField: some View {
        EditTextView(text: $viewModel.phone,
                     placeholder: "Digite o DDD + telefone *",
                     keyboard: .phonePad,
                     error: "Entre com DDD + 8 ou 9 digitos",
                     failure: viewModel.phone.count < 11 || viewModel.phone.count >= 12)
        // TODO: mask
    }
    
    var birthdayField: some View {
        EditTextView(text: $viewModel.birthday,
                     placeholder: "Digite a data de aniversário dd/MM/yyyy *",
                     keyboard: .numberPad,
                     error: "Digite uma data válida",
                     failure: viewModel.birthday.count != 10)
        // TODO: mask
    }
    
    var genderField: some View {
        Picker("Gender", selection: $viewModel.gender) {
            ForEach(Gender.allCases, id: \.self) { value in
                Text(value.rawValue)
                    .tag(value)
            }
        }.pickerStyle(SegmentedPickerStyle())
    }
    
    var saveButton: some View {
        LoadingButtonView(action: {
            viewModel.signUp()
        },
          text: "Realize o seu cadastro",
          showProgress: self.viewModel.uiState == SignUpUIState.loading,
                          disable: !viewModel.email.isEmail() ||
                          viewModel.password.count < 8 ||
                          viewModel.fullName.count < 3 ||
                          viewModel.document.count != 11 ||
                          viewModel.phone.count < 10 || viewModel.phone.count >= 12 ||
                          viewModel.birthday.count != 10)
    }
}

// MARK: - PREVIEW

#Preview("Light") {
    VStack {
        let viewModel = SignUpViewModel(interactor: SignUpInteractor())
        SignUpView(viewModel: viewModel)
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        let viewModel = SignUpViewModel(interactor: SignUpInteractor())
        SignUpView(viewModel: viewModel)
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.dark)
}
