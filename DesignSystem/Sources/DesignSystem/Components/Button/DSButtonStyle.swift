import SwiftUI

public enum DSButtonVariant: Sendable {
    case primario, secundario, texto
}

public struct DSButtonStyle: ButtonStyle {
    
    var variante: DSButtonVariant = .primario

    public func makeBody(configuration: Configuration) -> some View {
        Corpo(configuration: configuration, variante: variante)
    }

    private struct Corpo: View {
        let configuration: Configuration
        let variante: DSButtonVariant

        @Environment(\.dsTheme) private var theme
        @Environment(\.isEnabled) private var habilitado
        @Environment(\.accessibilityReduceMotion) private var reduzirMovimento

        var body: some View {
            let forma = RoundedRectangle(cornerRadius: DSRadius.md)

            configuration.label
                .font(theme.corpo.weight(.semibold))
                .foregroundStyle(variante == .primario ? theme.textoSobreAcao : theme.acao)
                .padding(.horizontal, DSSpacing.md)
                .frame(maxWidth: .infinity, minHeight: 48)
                .background(variante == .primario ? theme.acao : .clear, in: forma)
                .overlay {
                    if variante == .secundario { forma.strokeBorder(theme.acao) }
                }
                .contentShape(forma)
                .opacity(habilitado ? 1 : 0.4)
                .scaleEffect(configuration.isPressed && !reduzirMovimento ? 0.97 : 1)
                .animation(.snappy(duration: 0.2), value: configuration.isPressed)
        }
    }
}
