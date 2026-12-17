import SwiftUI

enum AppearancePreference: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: return "System Appearance"
        case .light: return "Light (Day)"
        case .dark: return "Dark (Night)"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

enum ThemeManager {
    static let appearanceStorageKey = "appearancePreference"

    static func preferredColorScheme(for rawValue: String) -> ColorScheme? {
        guard let preference = AppearancePreference(rawValue: rawValue) else {
            return AppearancePreference.dark.colorScheme
        }
        return preference.colorScheme
    }
}

enum AppMetrics {
    static let screenPadding: CGFloat = 16
    static let cardPadding: CGFloat = 16
    static let cardCornerRadius: CGFloat = 20
    static let smallCornerRadius: CGFloat = 12
    static let sectionSpacing: CGFloat = 18
    static let itemSpacing: CGFloat = 12
    static let borderWidth: CGFloat = 1
}

struct FintechCardStyle: ViewModifier {
    var backgroundColor: Color = AppColors.cardBackground
    var borderColor: Color = AppColors.borderColor
    var cornerRadius: CGFloat = AppMetrics.cardCornerRadius
    var padding: CGFloat = AppMetrics.cardPadding

    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(borderColor, lineWidth: AppMetrics.borderWidth)
            )
    }
}

extension View {
    func fintechCard(
        backgroundColor: Color = AppColors.cardBackground,
        borderColor: Color = AppColors.borderColor,
        cornerRadius: CGFloat = AppMetrics.cardCornerRadius,
        padding: CGFloat = AppMetrics.cardPadding
    ) -> some View {
        modifier(
            FintechCardStyle(
                backgroundColor: backgroundColor,
                borderColor: borderColor,
                cornerRadius: cornerRadius,
                padding: padding
            )
        )
    }
}
