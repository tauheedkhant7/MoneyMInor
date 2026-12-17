import SwiftUI

struct TechnicalSignalDetailSheet: View {
    let analysis: SignalAnalysisResult
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: AppMetrics.sectionSpacing) {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(analysis.instrument)
                                    .font(.title2.weight(.bold))
                                    .foregroundStyle(AppColors.primaryText)
                                Text("\(analysis.action.rawValue) • \(analysis.timeframe.rawValue)")
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(actionColor)
                            }
                            Spacer()
                            Text(analysis.signalStrength)
                                .font(.headline.weight(.bold).monospacedDigit())
                                .foregroundStyle(AppColors.royalGold)
                        }

                        Text("\(analysis.dataSource.displayName) · not live market data")
                            .font(.caption)
                            .foregroundStyle(AppColors.secondaryText)
                        Text("Rules-based technical output. Signal strength counts indicator confirmations; it is not a probability of winning.")
                            .font(.footnote)
                            .foregroundStyle(AppColors.secondaryText)
                    }
                    .fintechCard()

                    if let indicators = analysis.indicators {
                        VStack(alignment: .leading, spacing: 12) {
                            sectionTitle("INDICATORS")
                            detailRow("EMA 20", value: price(indicators.ema20))
                            Divider().overlay(AppColors.borderColor)
                            detailRow("EMA 50", value: price(indicators.ema50))
                            Divider().overlay(AppColors.borderColor)
                            detailRow("RSI 14", value: String(format: "%.1f (previous %.1f)", indicators.rsi14, indicators.previousRSI14))
                            Divider().overlay(AppColors.borderColor)
                            detailRow("MACD", value: String(format: "%.5f · signal %.5f", indicators.macdLine, indicators.macdSignal))
                            Divider().overlay(AppColors.borderColor)
                            detailRow("ATR 14", value: price(indicators.atr14))
                        }
                        .fintechCard()
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        sectionTitle("WHY THIS RESULT")
                        ForEach(Array(analysis.confirmationDetails.enumerated()), id: \.offset) { item in
                            let state = item.offset < analysis.confirmationStates.count
                                ? analysis.confirmationStates[item.offset]
                                : nil
                            let icon = state == true
                                ? "checkmark.circle.fill"
                                : state == false ? "xmark.circle" : "info.circle"
                            let color = state == true
                                ? AppColors.primaryGreen
                                : state == false ? AppColors.warningOrange : AppColors.secondaryText
                            Label(item.element, systemImage: icon)
                                .font(.subheadline)
                                .foregroundStyle(color)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        ForEach(analysis.rejectionReasons, id: \.self) { reason in
                            Label(reason, systemImage: "exclamationmark.circle")
                                .font(.subheadline)
                                .foregroundStyle(AppColors.warningOrange)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .fintechCard()

                    if let entry = analysis.entryPrice,
                       let stop = analysis.stopLoss,
                       let target = analysis.takeProfit {
                        VStack(alignment: .leading, spacing: 12) {
                            sectionTitle("RISK LEVELS")
                            detailRow("Entry", value: price(entry))
                            Divider().overlay(AppColors.borderColor)
                            detailRow("Stop loss", value: price(stop), valueColor: AppColors.sellRed)
                            Divider().overlay(AppColors.borderColor)
                            detailRow("Take profit", value: price(target), valueColor: AppColors.primaryGreen)
                            if let ratio = analysis.riskRewardRatio {
                                Divider().overlay(AppColors.borderColor)
                                detailRow("Risk/reward", value: String(format: "1:%.2f", ratio))
                            }
                            if let lots = analysis.estimatedPositionLots {
                                Divider().overlay(AppColors.borderColor)
                                detailRow("Estimated position", value: String(format: "%.2f lots", lots))
                            }
                            if let risk = analysis.estimatedRiskAmount {
                                Divider().overlay(AppColors.borderColor)
                                detailRow("Estimated account risk", value: String(format: "%.2f", risk))
                            }
                        }
                        .fintechCard()
                    }

                    Text("Evaluated \(analysis.evaluatedAt.formatted(date: .abbreviated, time: .shortened))")
                        .font(.caption)
                        .foregroundStyle(AppColors.secondaryText)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                .padding(AppMetrics.screenPadding)
            }
            .background(AppColors.mainBackground)
            .navigationTitle("Signal Analysis")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    private var actionColor: Color {
        switch analysis.action {
        case .buy: AppColors.primaryGreen
        case .sell: AppColors.sellRed
        case .hold: AppColors.secondaryText
        }
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(AppTypography.sectionTitle)
            .foregroundStyle(AppColors.secondaryText)
    }

    private func detailRow(_ title: String, value: String, valueColor: Color = AppColors.primaryText) -> some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .foregroundStyle(AppColors.secondaryText)
            Spacer(minLength: 10)
            Text(value)
                .font(.system(.subheadline, design: .rounded).monospacedDigit())
                .foregroundStyle(valueColor)
                .multilineTextAlignment(.trailing)
        }
    }

    private func price(_ value: Double) -> String {
        String(format: abs(value) < 10 ? "%.5f" : "%.2f", value)
    }
}
