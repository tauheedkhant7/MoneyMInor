import SwiftUI

struct SignalDetailSheet: View {
    let signal: ForexSignal
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 16) {
                    // Header Pair Card
                    HStack(spacing: 14) {
                        CurrencyPairFlagsView(
                            baseCode: signal.baseCode,
                            quoteCode: signal.quoteCode,
                            size: 40
                        )

                        VStack(alignment: .leading, spacing: 3) {
                            Text(signal.pair)
                                .font(.system(size: 22, weight: .bold))
                                .foregroundStyle(AppColors.primaryText)
                            Text(signal.description)
                                .font(AppTypography.body)
                                .foregroundStyle(AppColors.secondaryText)
                        }

                        Spacer()

                        Text(signal.direction.rawValue)
                            .font(.system(size: 13, weight: .heavy))
                            .foregroundStyle(signal.direction.color)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(signal.direction.badgeBackground)
                            .clipShape(Capsule())
                    }
                    .fintechCard()

                    // Key Levels
                    VStack(alignment: .leading, spacing: 12) {
                        Text("TRADE LEVELS")
                            .font(AppTypography.sectionTitle)
                            .foregroundStyle(AppColors.secondaryText)

                        levelRow(title: "Entry Price", value: signal.entryPrice, color: AppColors.primaryText)
                        Divider().overlay(AppColors.borderColor)
                        levelRow(title: "Stop Loss", value: signal.stopLoss, color: AppColors.sellRed)
                        Divider().overlay(AppColors.borderColor)
                        levelRow(title: "Take Profit 1", value: signal.takeProfit1, color: AppColors.primaryGreen)
                        Divider().overlay(AppColors.borderColor)
                        levelRow(title: "Take Profit 2", value: signal.takeProfit2, color: AppColors.primaryGreen)
                        Divider().overlay(AppColors.borderColor)
                        levelRow(title: "Take Profit 3", value: signal.takeProfit3, color: AppColors.primaryGreen)
                    }
                    .fintechCard()

                    // Analytics
                    VStack(alignment: .leading, spacing: 12) {
                        Text("SIGNAL ANALYTICS")
                            .font(AppTypography.sectionTitle)
                            .foregroundStyle(AppColors.secondaryText)

                        levelRow(title: "Status", value: signal.status.rawValue, color: signal.status.color)
                        Divider().overlay(AppColors.borderColor)
                        levelRow(title: "Risk Level", value: signal.riskLevel.rawValue, color: signal.riskLevel.color)
                        Divider().overlay(AppColors.borderColor)
                        levelRow(
                            title: "Signal Strength",
                            value: signal.signalStrengthText,
                            color: AppColors.primaryGreen
                        )
                        if let timeframe = signal.timeframe {
                            Divider().overlay(AppColors.borderColor)
                            levelRow(title: "Timeframe", value: timeframe.rawValue, color: AppColors.primaryText)
                        }
                        Divider().overlay(AppColors.borderColor)
                        levelRow(title: "Data Source", value: signal.source.displayName, color: AppColors.secondaryText)
                        Divider().overlay(AppColors.borderColor)
                        levelRow(title: "Opened", value: signal.openedAt, color: AppColors.primaryText)
                        ForEach(Array(signal.technicalExplanations.enumerated()), id: \.offset) { item in
                            Divider().overlay(AppColors.borderColor)
                            Text(item.element)
                                .font(AppTypography.body)
                                .foregroundStyle(AppColors.secondaryText)
                        }

                        if let closedAt = signal.closedAt {
                            Divider().overlay(AppColors.borderColor)
                            levelRow(title: "Closed", value: closedAt, color: AppColors.secondaryText)
                        }

                        if let _ = signal.livePL {
                            Divider().overlay(AppColors.borderColor)
                            levelRow(title: "P/L (Pips)", value: signal.formattedPL, color: signal.plColor)
                        }
                    }
                    .fintechCard()
                }
                .padding(AppMetrics.screenPadding)
            }
            .background(AppColors.mainBackground)
            .navigationTitle("Signal Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundStyle(AppColors.primaryGreen)
                }
            }
        }
    }

    private func levelRow(title: String, value: String, color: Color) -> some View {
        HStack {
            Text(title)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.secondaryText)
            Spacer()
            Text(value)
                .font(AppTypography.numericMedium)
                .foregroundStyle(color)
        }
    }
}
