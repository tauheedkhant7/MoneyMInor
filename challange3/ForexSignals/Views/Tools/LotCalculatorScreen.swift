import SwiftUI

struct LotCalculatorScreen: View {
    @Bindable var viewModel: ToolsViewModel

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                CalculatorResultHero(
                    title: "Recommended Lot Size",
                    value: String(format: "%.2f Lots", viewModel.recommendedStandardLots),
                    subtitle: String(
                        format: "Risk Amount: $%.2f on %@ with %@ pip stop loss",
                        viewModel.lotRiskAmount,
                        viewModel.lotSelectedPair.id,
                        viewModel.lotStopLossPipsText.isEmpty ? "0" : viewModel.lotStopLossPipsText
                    ),
                    accentColor: AppColors.infoBlue
                )

                CalculatorPairSelector(selectedPair: $viewModel.lotSelectedPair)

                VStack(spacing: 14) {
                    CalculatorInputField(
                        label: "Account Balance",
                        suffix: "USD",
                        text: $viewModel.lotAccountBalanceText,
                        quickPresets: ["1000", "5000", "10000", "25000"]
                    )

                    CalculatorInputField(
                        label: "Risk Percentage",
                        suffix: "%",
                        text: $viewModel.lotRiskPercentText,
                        quickPresets: ["0.5", "1.0", "2.0", "3.0"]
                    )

                    CalculatorInputField(
                        label: "Stop Loss Distance",
                        suffix: "PIPS",
                        text: $viewModel.lotStopLossPipsText,
                        quickPresets: ["15", "30", "50", "80"]
                    )
                }
                .fintechCard()

                VStack(alignment: .leading, spacing: 10) {
                    Text("EQUIVALENT UNITS")
                        .font(AppTypography.sectionTitle)
                        .foregroundStyle(AppColors.secondaryText)

                    unitRow("Standard Lots", value: String(format: "%.2f", viewModel.recommendedStandardLots))
                    Divider().overlay(AppColors.borderColor)
                    unitRow("Mini Lots", value: String(format: "%.1f", viewModel.recommendedStandardLots * 10))
                    Divider().overlay(AppColors.borderColor)
                    unitRow("Micro Lots", value: String(format: "%.0f", viewModel.recommendedStandardLots * 100))
                }
                .fintechCard()
            }
            .padding(AppMetrics.screenPadding)
        }
        .background(AppColors.mainBackground)
        .navigationTitle("Lot Calculator")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(AppColors.mainBackground, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }

    private func unitRow(_ title: String, value: String) -> some View {
        HStack {
            Text(title)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.secondaryText)
            Spacer()
            Text(value)
                .font(AppTypography.numericMedium)
                .foregroundStyle(AppColors.primaryText)
        }
    }
}
