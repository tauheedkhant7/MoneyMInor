import SwiftUI

struct PipCalculatorScreen: View {
    @Bindable var viewModel: ToolsViewModel

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                CalculatorResultHero(
                    title: "Total Pip Value",
                    value: String(format: "$%.2f", viewModel.totalPipValue),
                    subtitle: String(
                        format: "$%.2f per pip on %@ (%@ lots)",
                        viewModel.pipValuePerPip,
                        viewModel.pipSelectedPair.id,
                        viewModel.pipLotSizeText.isEmpty ? "0" : viewModel.pipLotSizeText
                    )
                )

                CalculatorPairSelector(selectedPair: $viewModel.pipSelectedPair)

                VStack(spacing: 14) {
                    CalculatorInputField(
                        label: "Trade Size (Lots)",
                        suffix: "LOTS",
                        text: $viewModel.pipLotSizeText,
                        quickPresets: ["0.01", "0.10", "0.50", "1.00", "2.00"]
                    )

                    CalculatorInputField(
                        label: "Number of Pips",
                        suffix: "PIPS",
                        text: $viewModel.pipCountText,
                        quickPresets: ["10", "25", "50", "100"]
                    )
                }
                .fintechCard()

                // Lot Size Breakdown
                VStack(alignment: .leading, spacing: 10) {
                    Text("PIP VALUE BREAKDOWN")
                        .font(AppTypography.sectionTitle)
                        .foregroundStyle(AppColors.secondaryText)

                    breakdownRow("Standard Lot (1.00)", value: viewModel.pipSelectedPair.pipValuePerStandardLotUSD)
                    Divider().overlay(AppColors.borderColor)
                    breakdownRow("Mini Lot (0.10)", value: viewModel.pipSelectedPair.pipValuePerStandardLotUSD * 0.1)
                    Divider().overlay(AppColors.borderColor)
                    breakdownRow("Micro Lot (0.01)", value: viewModel.pipSelectedPair.pipValuePerStandardLotUSD * 0.01)
                }
                .fintechCard()
            }
            .padding(AppMetrics.screenPadding)
        }
        .background(AppColors.mainBackground)
        .navigationTitle("Pip Calculator")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(AppColors.mainBackground, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }

    private func breakdownRow(_ title: String, value: Double) -> some View {
        HStack {
            Text(title)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.secondaryText)
            Spacer()
            Text(String(format: "$%.2f / pip", value))
                .font(AppTypography.numericSmall)
                .foregroundStyle(AppColors.primaryText)
        }
    }
}
