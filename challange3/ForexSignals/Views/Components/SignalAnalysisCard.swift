import SwiftUI

struct SignalAnalysisCard: View {
    let analysis: SignalAnalysisResult
    let onTap: () -> Void

    private var accent: Color {
        switch analysis.action {
        case .buy: AppColors.primaryGreen
        case .sell: AppColors.sellRed
        case .hold: AppColors.secondaryText
        }
    }

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(analysis.instrument)
                            .font(.title3.weight(.bold))
                            .foregroundStyle(AppColors.primaryText)
                        Text("\(analysis.timeframe.rawValue) • \(analysis.dataSource.displayName)")
                            .font(.caption)
                            .foregroundStyle(AppColors.secondaryText)
                    }
                    Spacer()
                    Text(analysis.action.rawValue)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(accent)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(accent.opacity(0.14), in: Capsule())
                }

                if analysis.action == .hold {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("No valid opportunity")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(AppColors.primaryText)
                        ForEach(analysis.rejectionReasons, id: \.self) { reason in
                            Text(reason)
                                .font(.subheadline)
                                .foregroundStyle(AppColors.secondaryText)
                        }
                    }
                } else {
                    HStack(spacing: 0) {
                        level(title: "Entry", value: analysis.entryPrice)
                        level(title: "Stop loss", value: analysis.stopLoss)
                        level(title: "Take profit", value: analysis.takeProfit)
                    }

                    HStack(spacing: 6) {
                        Image(systemName: "checkmark.seal")
                            .foregroundStyle(AppColors.royalGold)
                        Text("Signal Strength")
                            .foregroundStyle(AppColors.secondaryText)
                        Text("\(analysis.signalStrength) · \(analysis.signalStrengthTitle)")
                            .foregroundStyle(AppColors.royalGold)
                            .fontWeight(.semibold)
                    }
                    .font(.caption)
                }

                HStack {
                    Text("Why this signal?")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppColors.primaryGreen)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppColors.secondaryText)
                }
            }
            .fintechCard(padding: 15)
            .contentShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityHint("Opens indicator explanations and risk levels")
    }

    private func level(title: String, value: Double?) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption2)
                .foregroundStyle(AppColors.secondaryText)
                .lineLimit(1)
            Text(value.map(formatPrice) ?? "—")
                .font(.system(.caption, design: .rounded).weight(.semibold).monospacedDigit())
                .foregroundStyle(AppColors.primaryText)
                .lineLimit(1)
                .minimumScaleFactor(0.75)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func formatPrice(_ value: Double) -> String {
        String(format: abs(value) < 10 ? "%.5f" : "%.2f", value)
    }
}
