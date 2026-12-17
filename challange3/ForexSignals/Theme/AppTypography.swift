import SwiftUI

enum AppTypography {
    static let splashTitle = Font.system(size: 30, weight: .bold, design: .rounded)
    static let splashSubtitle = Font.system(size: 16, weight: .medium, design: .rounded)

    static let headerTitle = Font.system(size: 20, weight: .bold, design: .default)
    static let headerSubtitle = Font.system(size: 13, weight: .medium, design: .default)

    static let sectionTitle = Font.system(size: 13, weight: .bold, design: .default)
    static let cardTitle = Font.system(size: 17, weight: .bold, design: .default)
    static let cardSubtitle = Font.system(size: 13, weight: .regular, design: .default)

    static let statLabel = Font.system(size: 10, weight: .bold, design: .default)
    static let statValue = Font.system(size: 24, weight: .bold, design: .rounded)

    static let numericLarge = Font.system(size: 22, weight: .bold, design: .rounded).monospacedDigit()
    static let numericMedium = Font.system(size: 16, weight: .semibold, design: .rounded).monospacedDigit()
    static let numericSmall = Font.system(size: 13, weight: .semibold, design: .rounded).monospacedDigit()

    static let body = Font.system(size: 14, weight: .regular, design: .default)
    static let bodyMedium = Font.system(size: 14, weight: .medium, design: .default)
    static let caption = Font.system(size: 12, weight: .medium, design: .default)
    static let badge = Font.system(size: 11, weight: .bold, design: .default)
}
