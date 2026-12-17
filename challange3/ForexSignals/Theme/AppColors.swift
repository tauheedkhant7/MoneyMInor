import SwiftUI
import UIKit

enum AppColors {
    static let mainBackground = adaptive(dark: 0x10151D, light: 0xF5F7FA)
    static let secondaryBackground = adaptive(dark: 0x171F2B, light: 0xFFFFFF)
    static let cardBackground = adaptive(dark: 0x1D2735, light: 0xFFFFFF)

    static let royalGold = adaptive(dark: 0xD4AF37, light: 0xA77B18)
    static let brightGold = adaptive(dark: 0xF2C94C, light: 0xA77B18)
    static let vipGold = brightGold
    static let vipGoldDark = royalGold
    static let darkGold = adaptive(dark: 0x332A14, light: 0xFFF4D6)

    static let primaryGreen = adaptive(dark: 0x0DB88A, light: 0x078B68)
    static let darkGreen = adaptive(dark: 0x103A32, light: 0xDDF3EB)
    static let sellRed = adaptive(dark: 0xE94444, light: 0xD93445)
    static let darkRed = adaptive(dark: 0x3A1A22, light: 0xFBE7EA)
    static let warningOrange = adaptive(dark: 0xF2C94C, light: 0xA77B18)
    static let darkOrange = adaptive(dark: 0x332A14, light: 0xFFF4D6)
    static let infoBlue = adaptive(dark: 0x3B82F6, light: 0x2863B6)
    static let purpleAccent = adaptive(dark: 0x8B5CF6, light: 0x7044B8)

    static let primaryText = adaptive(dark: 0xF5F7FA, light: 0x172033)
    static let secondaryText = adaptive(dark: 0x929FB3, light: 0x68758A)

    static let borderColor = adaptive(dark: 0x283446, light: 0xDCE2EA)
    static let goldBorder = adaptive(dark: 0xD4AF37, light: 0xA77B18, alpha: 0.42)

    private static func adaptive(dark: UInt, light: UInt, alpha: CGFloat = 1) -> Color {
        Color(
            uiColor: UIColor { traits in
                let hex = traits.userInterfaceStyle == .dark ? dark : light
                let red = CGFloat((hex >> 16) & 0xFF) / 255
                let green = CGFloat((hex >> 8) & 0xFF) / 255
                let blue = CGFloat(hex & 0xFF) / 255
                return UIColor(red: red, green: green, blue: blue, alpha: alpha)
            }
        )
    }
}

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        let red = Double((hex >> 16) & 0xFF) / 255.0
        let green = Double((hex >> 8) & 0xFF) / 255.0
        let blue = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: red, green: green, blue: blue, opacity: alpha)
    }
}
