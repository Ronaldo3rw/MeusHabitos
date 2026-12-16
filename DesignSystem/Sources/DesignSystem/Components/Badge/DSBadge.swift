import SwiftUI

public struct DSBadge: View {
    public enum Tom: Sendable { case sucesso, erro }

    private let texto: LocalizedStringKey
    private let tom: Tom
    @Environment(\.dsTheme) private var theme

    public init(_ texto: LocalizedStringKey, tom: Tom) {
        self.texto = texto
        self.tom = tom
    }

    public var body: some View {
        let cor = tom == .sucesso ? theme.sucesso : theme.erro

        Text(texto)
            .font(.caption.weight(.semibold))
            .foregroundStyle(cor)
            .padding(.horizontal, DSSpacing.sm)
            .padding(.vertical, DSSpacing.xs)
            .background(cor.opacity(0.12), in: .capsule)
    }
}

#Preview("Light") {
    VStack {
        
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        VStack(spacing: DSSpacing.md) {
            DSBadge("Ativo", tom: .sucesso)
//            DSTextField("E-mail", texto: $email,
//                        erro: email.contains("@") ? nil : "Digite um e-mail válido")
//            DSButton("Entrar", carregando: carregando) { carregando = true }
            DSButton("Criar conta", variante: .secundario) {}
            DSButton("Esqueci a senha", variante: .texto) {}
        }
        .padding(DSSpacing.lg)
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.dark)
}

//#Preview {
//    @Previewable @State var email = ""
//    @Previewable @State var carregando = false
//
//    VStack(spacing: DSSpacing.md) {
//        DSBadge("Ativo", tom: .sucesso)
//        DSTextField("E-mail", texto: $email,
//                    erro: email.contains("@") ? nil : "Digite um e-mail válido")
//        DSButton("Entrar", carregando: carregando) { carregando = true }
//        DSButton("Criar conta", variante: .secundario) {}
//        DSButton("Esqueci a senha", variante: .texto) {}
//    }
//    .padding(DSSpacing.lg)
//}
