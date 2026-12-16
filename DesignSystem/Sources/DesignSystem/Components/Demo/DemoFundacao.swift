import SwiftUI

struct DemoFundacao: View {
    
    @Environment(\.dsTheme) private var theme

    var body: some View {
        VStack(spacing: DSSpacing.md) {
            Text("Olá, Design System").font(theme.titulo)
            Text("Tokens funcionando").font(theme.corpo)
        }
        .foregroundStyle(theme.texto)
        .padding(DSSpacing.lg)
        .background(theme.acao, in: .rect(cornerRadius: DSRadius.md))
    }
}

// MARK: - Preview

#Preview("Light") {
    VStack {
        DemoFundacao()
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        DemoFundacao()
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.dark)
}
