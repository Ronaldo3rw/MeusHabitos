import Foundation
import SwiftUI

public struct DSTheme: Sendable {
    public var fundo: Color
    public var texto: Color
    public var acao: Color
    public var textoSobreAcao: Color
    public var erro: Color
    public var sucesso: Color
    public var titulo: Font
    public var corpo: Font
    public var superficie: Color

    public static let padrao = DSTheme(
        fundo: Color(light: DSPaleta.branco, dark: DSPaleta.cinza900),
        texto: Color(light: DSPaleta.cinza900, dark: DSPaleta.branco),
        acao: Color(light: DSPaleta.azul600, dark: DSPaleta.azul300),
        textoSobreAcao: Color(light: DSPaleta.branco, dark: DSPaleta.cinza900),
        erro: Color(light: 0xB3261E, dark: 0xFFB4AB),
        sucesso: Color(light: 0x146C2E, dark: 0x7DDB93),
        titulo: .system(.title2).bold(),
        corpo: .system(.body),
        superficie: Color(light: DSPaleta.branco, dark: DSPaleta.preto)
    )
}

public extension EnvironmentValues {
    @Entry var dsTheme: DSTheme = .padrao
}
