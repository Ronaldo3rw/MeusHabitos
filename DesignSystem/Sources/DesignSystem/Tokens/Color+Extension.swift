import SwiftUI
import UIKit

enum DSPaleta {
    static let branco: UInt = 0xFFFFFF
    static let preto: UInt = 0x000000
    static let cinza900: UInt = 0x17191C
    static let azul600: UInt = 0x1F5EFF
    static let azul300: UInt = 0x8FB0FF
}

extension Color {
    init(light: UInt, dark: UInt) {
        self.init(uiColor: UIColor { traits in
            let hex = traits.userInterfaceStyle == .dark ? dark : light
            return UIColor(
                red: CGFloat((hex >> 16) & 0xFF) / 255,
                green: CGFloat((hex >> 8) & 0xFF) / 255,
                blue: CGFloat(hex & 0xFF) / 255,
                alpha: 1
            )
        })
    }
}
