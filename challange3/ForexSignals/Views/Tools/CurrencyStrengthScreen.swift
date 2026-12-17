import SwiftUI

struct CurrencyStrengthScreen: View {
    @Bindable var viewModel: ToolsViewModel

    private var strongest: CurrencyStrengthEntry? { viewModel.currencyStrengths.first }
    private var weakest: CurrencyStrengthEntry? { viewModel.currencyStrengths.last }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                // Strongest vs Weakest Spotlight
                if let strongest, let weakest {
                    HStack(spacing: 12) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("STRONGEST")
                                .font(AppTypography.statLabel)
                                .foregroundStyle(AppColors.primaryGreen)
                            HStack(spacing: 6) {
                                Text(strongest.flag)
                                Text(strongest.code)
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundStyle(AppColors.primaryText)
                            }
                            Text(String(format: "Score %.1f / 10", strongest.score))
                                .font(AppTypography.caption)
                                .foregroundStyle(AppColors.secondaryText)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .fintechCard(
                            backgroundColor: AppColors.darkGreen.opacity(0.35),
                            borderColor: AppColors.primaryGreen.opacity(0.6)
                        )

                        VStack(alignment: .leading, spacing: 6) {
                            Text("WEAKEST")
                                .font(AppTypography.statLabel)
                                .foregroundStyle(AppColors.sellRed)
                            HStack(spacing: 6) {
                                Text(weakest.flag)
                                Text(weakest.code)
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundStyle(AppColors.primaryText)
                            }
                            Text(String(format: "Score %.1f / 10", weakest.score))
                                .font(AppTypography.caption)
                                .foregroundStyle(AppColors.secondaryText)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .fintechCard(
                            backgroundColor: AppColors.darkRed.opacity(0.35),
                            borderColor: AppColors.sellRed.opacity(0.6)
                        )
                    }
                }

                // Strength Meter List
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Text("REAL-TIME CURRENCY METER")
                            .font(AppTypography.sectionTitle)
                            .foregroundStyle(AppColors.secondaryText)

                        Spacer()

                        Button {
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                                viewModel.refreshCurrencyStrength()
                            }
                        } label: {
                            Label("Refresh", systemImage: "arrow.clockwise")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundStyle(AppColors.primaryGreen)
                        }
                        .buttonStyle(.plain)
                    }

                    ForEach(viewModel.currencyStrengths) { entry in
                        let barColor = strengthColor(for: entry.score)
                        VStack(spacing: 8) {
                            HStack {
                                Text(entry.flag)
                                    .font(.system(size: 20))
                                VStack(alignment: .leading, spacing: 1) {
                                    Text(entry.code)
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundStyle(AppColors.primaryText)
                                    Text(entry.name)
                                        .font(.system(size: 11.5))
                                        .foregroundStyle(AppColors.secondaryText)
                                }

                                Spacer()

                                Text(String(format: "%+.2f%%", entry.changePercent))
                                    .font(AppTypography.numericSmall)
                                    .foregroundStyle(entry.changePercent >= 0 ? AppColors.primaryGreen : AppColors.sellRed)

                                Text(String(format: "%.1f", entry.score))
                                    .font(.system(size: 15, weight: .bold, design: .rounded).monospacedDigit())
                                    .foregroundStyle(barColor)
                                    .frame(width: 36, alignment: .trailing)
                            }

                            GeometryReader { proxy in
                                ZStack(alignment: .leading) {
                                    Capsule()
                                        .fill(AppColors.secondaryBackground)
                                        .frame(height: 8)

                                    Capsule()
                                        .fill(barColor)
                                        .frame(width: proxy.size.width * CGFloat(entry.score / 10.0), height: 8)
                                }
                            }
                            .frame(height: 8)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .fintechCard()
            }
            .padding(AppMetrics.screenPadding)
        }
        .background(AppColors.mainBackground)
        .navigationTitle("Currency Strength")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(AppColors.mainBackground, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }

    private func strengthColor(for score: Double) -> Color {
        if score >= 6.5 { return AppColors.primaryGreen }
        if score >= 4.5 { return AppColors.warningOrange }
        return AppColors.sellRed
    }
}
