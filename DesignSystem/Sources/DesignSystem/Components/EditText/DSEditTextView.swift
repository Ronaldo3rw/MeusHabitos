import SwiftUI

struct DSEditTextView: View {
    
    @Binding var text: String
    
    var placeholder: String = ""
    var keyboard: UIKeyboardType = .default
    var error: String? = nil
    var failure: Bool? = nil
    var isSecure: Bool = false
    
    var body: some View {
        VStack {
            if isSecure {
                SecureField(placeholder, text: $text)
                    .textFieldStyle(DSTextFieldStyle())
                    .keyboardType(keyboard)
            } else {
                TextField(placeholder, text: $text)
                    .textFieldStyle(DSTextFieldStyle())
                    .keyboardType(keyboard)
            }
            
            if let error = error, failure == true, !text.isEmpty {
                Text(error)
                    .foregroundStyle(.red)
            }
        }
        .padding(.bottom, 10)
    }
}

// MARK: - Preview

#Preview("Light") {
    
    @State var email = "ana@email.com"
    @State var password = "habito123"
    @State var invalidEmail = "ana@"
    
    VStack(spacing: 8) {
        DSEditTextView(
            text: $email,
            placeholder: "E-mail",
            keyboard: .emailAddress
        )
        
        DSEditTextView(
            text: $password,
            placeholder: "Senha",
            isSecure: true
        )
        
        DSEditTextView(
            text: $invalidEmail,
            placeholder: "E-mail",
            keyboard: .emailAddress,
            error: "Digite um e-mail válido.",
            failure: true
        )
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .preferredColorScheme(.light)
}

#Preview("Dark") {
    
    @State var email = "ana@email.com"
    @State var password = "habito123"
    @State var invalidEmail = "ana@"
    
    VStack(spacing: 8) {
        DSEditTextView(
            text: $email,
            placeholder: "E-mail",
            keyboard: .emailAddress
        )
        
        DSEditTextView(
            text: $password,
            placeholder: "Senha",
            isSecure: true
        )
        
        DSEditTextView(
            text: $invalidEmail,
            placeholder: "E-mail",
            keyboard: .emailAddress,
            error: "Digite um e-mail válido.",
            failure: true
        )
    }
    .padding()
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .preferredColorScheme(.dark)
}
