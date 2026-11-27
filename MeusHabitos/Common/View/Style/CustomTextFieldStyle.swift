import SwiftUI

struct CustomTextFieldStyle: TextFieldStyle {
    public func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .foregroundStyle(Color("textColor"))
            .font(.system(.body, design: .default))
            .padding(.horizontal, 8)
            .padding(.vertical, 12)
            .overlay {
                RoundedRectangle(cornerRadius: 8.0)
                    .stroke(Color.green, lineWidth: 0.8)
            }
    }
}
