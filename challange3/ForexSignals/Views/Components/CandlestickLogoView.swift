import SwiftUI

struct MoneyMinerWordmark: View {
    var fontSize: CGFloat = 20
    var weight: Font.Weight = .bold
    var design: Font.Design = .default

    var body: some View {
        (
            Text("Money")
                .foregroundColor(AppColors.primaryText)
            +
            Text("Miner")
                .foregroundColor(AppColors.royalGold)
        )
        .font(.system(size: fontSize, weight: weight, design: design))
    }
}

struct CandlestickLogoView: View {
    var size: CGFloat = 88
    var cornerRadius: CGFloat = 24

    var body: some View {
        ZStack {
            // Deep obsidian & emerald backing
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(
                    RadialGradient(
                        colors: [
                            AppColors.darkGreen,
                            AppColors.mainBackground
                        ],
                        center: .center,
                        startRadius: size * 0.05,
                        endRadius: size * 0.75
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    AppColors.brightGold.opacity(0.85),
                                    AppColors.royalGold.opacity(0.45),
                                    AppColors.primaryGreen.opacity(0.45)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: max(1.2, size * 0.018)
                        )
                )

            // Emblem: Crown + 3 Candlesticks + Upward Golden Trend Arrow
            VStack(spacing: size * 0.04) {
                // Minimalist 3-peak Royal Gold Crown
                CrownShape()
                    .fill(
                        LinearGradient(
                            colors: [AppColors.brightGold, AppColors.royalGold],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: size * 0.38, height: size * 0.21)
                    .shadow(color: AppColors.royalGold.opacity(0.35), radius: size * 0.05, y: 1)

                ZStack {
                    // Upward Golden Trend Arrow behind candlesticks
                    TrendArrowShape()
                        .stroke(
                            LinearGradient(
                                colors: [AppColors.royalGold.opacity(0.65), AppColors.brightGold],
                                startPoint: .bottomLeading,
                                endPoint: .topTrailing
                            ),
                            style: StrokeStyle(
                                lineWidth: max(1.8, size * 0.032),
                                lineCap: .round,
                                lineJoin: .round
                            )
                        )
                        .frame(width: size * 0.62, height: size * 0.36)

                    // Three Financial Candlesticks (Emerald, Red, Emerald)
                    HStack(alignment: .bottom, spacing: size * 0.1) {
                        candle(
                            wickHeight: size * 0.30,
                            bodyHeight: size * 0.17,
                            bodyOffset: -size * 0.03,
                            color: AppColors.primaryGreen
                        )
                        candle(
                            wickHeight: size * 0.32,
                            bodyHeight: size * 0.16,
                            bodyOffset: size * 0.02,
                            color: AppColors.sellRed
                        )
                        candle(
                            wickHeight: size * 0.40,
                            bodyHeight: size * 0.24,
                            bodyOffset: size * 0.04,
                            color: AppColors.primaryGreen
                        )
                    }
                }
            }
            .padding(size * 0.12)
        }
        .frame(width: size, height: size)
    }

    private func candle(
        wickHeight: CGFloat,
        bodyHeight: CGFloat,
        bodyOffset: CGFloat,
        color: Color
    ) -> some View {
        ZStack {
            Capsule()
                .fill(color.opacity(0.95))
                .frame(width: max(1.8, size * 0.028), height: wickHeight)

            RoundedRectangle(cornerRadius: max(2, size * 0.025), style: .continuous)
                .fill(color)
                .frame(width: max(5.5, size * 0.105), height: bodyHeight)
                .offset(y: -bodyOffset)
        }
    }
}

private struct CrownShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        path.move(to: CGPoint(x: w * 0.08, y: h * 0.92))
        path.addLine(to: CGPoint(x: 0, y: h * 0.28))
        path.addLine(to: CGPoint(x: w * 0.28, y: h * 0.56))
        path.addLine(to: CGPoint(x: w * 0.50, y: 0))
        path.addLine(to: CGPoint(x: w * 0.72, y: h * 0.56))
        path.addLine(to: CGPoint(x: w, y: h * 0.28))
        path.addLine(to: CGPoint(x: w * 0.92, y: h * 0.92))
        path.closeSubpath()
        return path
    }
}

private struct TrendArrowShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width
        let h = rect.height
        path.move(to: CGPoint(x: w * 0.04, y: h * 0.92))
        path.addLine(to: CGPoint(x: w * 0.42, y: h * 0.56))
        path.addLine(to: CGPoint(x: w * 0.58, y: h * 0.68))
        path.addLine(to: CGPoint(x: w * 0.94, y: h * 0.08))

        // Arrowhead
        path.move(to: CGPoint(x: w * 0.76, y: h * 0.10))
        path.addLine(to: CGPoint(x: w * 0.94, y: h * 0.08))
        path.addLine(to: CGPoint(x: w * 0.92, y: h * 0.34))
        return path
    }
}

struct CurrencyPairFlagsView: View {
    let baseCode: String
    let quoteCode: String
    var size: CGFloat = 28

    var body: some View {
        HStack(spacing: -size * 0.28) {
            flagCircle(for: baseCode)
                .zIndex(1)
            flagCircle(for: quoteCode)
        }
    }

    private func flagCircle(for code: String) -> some View {
        ZStack {
            Circle()
                .fill(AppColors.secondaryBackground)
            Text(flagEmoji(for: code))
                .font(.system(size: size * 0.56))
        }
        .frame(width: size, height: size)
        .overlay(
            Circle()
                .stroke(AppColors.cardBackground, lineWidth: 2)
        )
    }

    private func flagEmoji(for code: String) -> String {
        switch code.uppercased() {
        case "USD": return "🇺🇸"
        case "EUR": return "🇪🇺"
        case "GBP": return "🇬🇧"
        case "JPY": return "🇯🇵"
        case "CAD": return "🇨🇦"
        case "CHF": return "🇨🇭"
        case "AUD": return "🇦🇺"
        case "NZD": return "🇳🇿"
        case "XAU": return "🥇"
        default: return "🌐"
        }
    }
}
