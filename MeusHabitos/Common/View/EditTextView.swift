import SwiftUI

struct EditTextView: View {
    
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
                    .textFieldStyle(CustomTextFieldStyle())
                    .keyboardType(keyboard)
            } else {
                TextField(placeholder, text: $text)
                    .textFieldStyle(CustomTextFieldStyle())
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

#Preview {
    EditTextView(text: .constant(""),
                 placeholder: "Texto",
                 error: "Campo inválido")
                    .padding()
                    
//    ForEach(ColorScheme.allCases, id: \.self) {
//        VStack {
//            EditTextView(text: .constant(""),
//                         placeholder: "E-mail",
//                         error: "Campo inválido")
//                .padding()
//        }
//        .frame(maxWidth: .infinity, maxHeight: .infinity)
////        .previewDevice("iPhone 18")
//        .preferredColorScheme($0)
//    }
    
}
