import SwiftUI

struct SignalCard: View {
    let signal: ForexSignal
    var showExtendedDetails: Bool = true
    var onTap: (() -> Void)? = nil

    var body: some View {
        Button {
            onTap?()
        } label: {
            VStack(alignment: .leading, spacing: 14) {
                // Top Row: Flags + Pair + Badges, with full-width description
                HStack(alignment: .center, spacing: 11) {
                    CurrencyPairFlagsView(
                        baseCode: signal.baseCode,
                        quoteCode: signal.quoteCode,
                        size: 32
                    )

                    VStack(alignment: .leading, spacing: 2) {
                        HStack(spacing: 6) {
                            Text(signal.pair)
                                .font(.system(size: 17, weight: .bold))
                                .foregroundStyle(AppColors.primaryText)
                                .lineLimit(1)

                            Circle()
                                .fill(signal.status == .active ? AppColors.primaryGreen : AppColors.secondaryText)
                                .frame(width: 6, height: 6)

                            Spacer(minLength: 4)

                            HStack(spacing: 6) {
                                // BUY / SELL badge
                                HStack(spacing: 3) {
                                    Image(systemName: signal.direction.iconName)
                                        .font(.system(size: 10, weight: .bold))
                                    Text(signal.direction.rawValue)
                                        .font(AppTypography.badge)
                                }
                                .foregroundStyle(signal.direction.color)
                                .padding(.horizontal, 9)
                                .padding(.vertical, 5)
                                .background(signal.direction.badgeBackground)
                                .clipShape(Capsule())
                                .fixedSize()

                                // ACTIVE / CLOSED badge
                                Text(signal.status.rawValue)
                                    .font(AppTypography.badge)
                                    .foregroundStyle(signal.status.color)
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 5)
                                    .background(
                                        signal.status == .active
                                        ? AppColors.darkGreen.opacity(0.65)
                                        : AppColors.secondaryBackground
                                    )
                                    .clipShape(Capsule())
                                    .fixedSize()
                            }
                        }

                        Text(signal.description)
                            .font(AppTypography.cardSubtitle)
                            .foregroundStyle(AppColors.secondaryText)
                            .lineLimit(1)
                            .minimumScaleFactor(0.9)
                    }
                }

                // Middle Metrics Grid
                if showExtendedDetails {
                    HStack(spacing: 10) {
                        metricCell(label: "Entry", value: signal.entryPrice, valueColor: AppColors.primaryText)
                        metricCell(label: "Risk", value: signal.riskLevel.rawValue, valueColor: signal.riskLevel.color)
                        metricCell(label: "Signal Strength", value: signal.signalStrengthText, valueColor: AppColors.brightGold)
                        if signal.status == .active, signal.livePL != nil {
                            metricCell(
                                label: signal.source == .live ? "Live P/L" : "Sample P/L",
                                value: signal.formattedPL,
                                valueColor: signal.plColor
                            )
                        } else if signal.status == .closed, signal.livePL != nil {
                            metricCell(label: "Final P/L", value: signal.formattedPL, valueColor: signal.plColor)
                        }
                    }
                    .padding(10)
                    .background(AppColors.secondaryBackground.opacity(0.85))
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(AppColors.borderColor.opacity(0.6), lineWidth: 0.75)
                    )
                } else {
                    HStack(spacing: 12) {
                        Label("Signal Strength: \(signal.signalStrengthText)", systemImage: "checkmark.seal")
                            .font(AppTypography.caption)
                            .foregroundStyle(AppColors.brightGold)
                        Spacer()
                        if signal.status == .active {
                            Text("\(signal.source == .live ? "Live P/L" : "Sample P/L"): \(signal.formattedPL)")
                                .font(AppTypography.numericSmall)
                                .foregroundStyle(signal.plColor)
                        }
                    }
                }

                // Bottom Footer: Opened / Closed Timestamps
                HStack(spacing: 12) {
                    Label("Opened: \(signal.openedAt)", systemImage: "clock")
                        .font(.system(size: 11.5, weight: .medium))
                        .foregroundStyle(AppColors.secondaryText)

                    Spacer()

                    if let closedAt = signal.closedAt {
                        Text("Closed: \(closedAt)")
                            .font(.system(size: 11.5, weight: .medium))
                            .foregroundStyle(AppColors.secondaryText)
                    } else {
                        Text(signal.marketIndicator)
                            .font(.system(size: 11.5, weight: .semibold))
                            .foregroundStyle(AppColors.royalGold)
                    }
                }
            }
            .fintechCard(
                backgroundColor: AppColors.cardBackground,
                borderColor: signal.status == .active ? AppColors.royalGold.opacity(0.32) : AppColors.borderColor.opacity(0.75),
                cornerRadius: 20,
                padding: 15
            )
        }
        .buttonStyle(.plain)
    }

    private func metricCell(label: String, value: String, valueColor: Color) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(label)
                .font(.system(size: 10.5, weight: .medium))
                .foregroundStyle(AppColors.secondaryText)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
            Text(value)
                .font(.system(size: 13, weight: .bold, design: .rounded).monospacedDigit())
                .foregroundStyle(valueColor)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func shortTime(_ timestamp: String) -> String {
        let parts = timestamp.components(separatedBy: ", ")
        return parts.count > 1 ? parts[1] : timestamp
    }
}
