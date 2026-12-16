import SwiftUI

public struct DSButton: View {
    private let titulo: LocalizedStringKey
    private let variante: DSButtonVariant
    private let carregando: Bool
    private let acao: () -> Void

    public init(_ titulo: LocalizedStringKey,
                variante: DSButtonVariant = .primario,
                carregando: Bool = false,
                acao: @escaping () -> Void) {
        self.titulo = titulo
        self.variante = variante
        self.carregando = carregando
        self.acao = acao
    }

    public var body: some View {
        Button {
            if !carregando { acao() }
        } label: {
            Text(titulo)
                .opacity(carregando ? 0 : 1) // mantém o tamanho
                .overlay { if carregando { ProgressView().tint(.primary) } }
        }
        .buttonStyle(DSButtonStyle(variante: variante))
        .accessibilityLabel(Text(titulo))
        .accessibilityValue(carregando ? Text("Carregando") : Text(""))
    }
}


#Preview("Light") {
    VStack {
        DSButton("Título de teste",
                 variante: DSButtonVariant.primario,
                 carregando: false) {
            print("Clicou no botão")
        }
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.light)
}

#Preview("Dark") {
    VStack {
        DSButton("Título de teste",
                 variante: DSButtonVariant.primario,
                 carregando: false) {
            print("Clicou no botão")
        }
    }.padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .preferredColorScheme(.dark)
}
