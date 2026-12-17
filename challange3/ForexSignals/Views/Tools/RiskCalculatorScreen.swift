import SwiftUI

struct RiskCalculatorScreen: View {
    @Bindable var viewModel: ToolsViewModel

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                CalculatorResultHero(
                    title: "Estimated Risk Amount",
                    value: String(format: "$%.2f", viewModel.riskDollarAmount),
                    subtitle: String(
                        format: "%.2f%% of account • %.1f pips stop distance",
                        viewModel.riskPercentageOfAccount,
                        viewModel.riskStopLossPips
                    ),
                    accentColor: viewModel.riskPercentageOfAccount > 3.0 ? AppColors.sellRed : AppColors.warningOrange
                )

                CalculatorPairSelector(selectedPair: $viewModel.riskSelectedPair)

                VStack(spacing: 14) {
                    CalculatorInputField(
                        label: "Account Balance",
                        suffix: "USD",
                        text: $viewModel.riskAccountBalanceText
                    )

                    CalculatorInputField(
                        label: "Entry Price",
                        suffix: "PRICE",
                        text: $viewModel.riskEntryPriceText
                    )

                    CalculatorInputField(
                        label: "Stop Loss Price",
                        suffix: "SL",
                        text: $viewModel.riskStopLossPriceText
                    )

                    CalculatorInputField(
                        label: "Position Size",
                        suffix: "LOTS",
                        text: $viewModel.riskLotSizeText,
                        quickPresets: ["0.10", "0.25", "0.50", "1.00"]
                    )
                }
                .fintechCard()

                VStack(alignment: .leading, spacing: 10) {
                    Text("REWARD PROJECTIONS (R:R)")
                        .font(AppTypography.sectionTitle)
                        .foregroundStyle(AppColors.secondaryText)

                    rrRow("1 : 1 Target", multiplier: 1.0)
                    Divider().overlay(AppColors.borderColor)
                    rrRow("1 : 2 Target", multiplier: 2.0)
                    Divider().overlay(AppColors.borderColor)
                    rrRow("1 : 3 Target", multiplier: 3.0)
                }
                .fintechCard()
            }
            .padding(AppMetrics.screenPadding)
        }
        .background(AppColors.mainBackground)
        .navigationTitle("Risk Calculator")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(AppColors.mainBackground, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }

    private func rrRow(_ label: String, multiplier: Double) -> some View {
        let profit = viewModel.riskDollarAmount * multiplier
        let pips = viewModel.riskStopLossPips * multiplier
        return HStack {
            Text(label)
                .font(AppTypography.bodyMedium)
                .foregroundStyle(AppColors.secondaryText)
            Spacer()
            Text(String(format: "+$%.2f (%.1f pips)", profit, pips))
                .font(AppTypography.numericSmall)
                .foregroundStyle(AppColors.primaryGreen)
        }
    }
}
