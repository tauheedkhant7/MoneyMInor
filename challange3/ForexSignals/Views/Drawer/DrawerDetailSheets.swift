import SwiftUI

struct DrawerDetailSheetView: View {
    let sheetType: DrawerSheet
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 14) {
                    switch sheetType {
                    case .userManual:
                        manualCard(
                            step: "1. Reading Signals",
                            detail: "Each signal shows its currency pair, direction, entry, risk, and indicator confirmation strength."
                        )
                        manualCard(
                            step: "2. Risk Management",
                            detail: "Use the Lot Calculator and Risk Calculator in the Tools tab before opening any position to keep risk between 1% and 2%."
                        )
                        manualCard(
                            step: "3. Economic Events",
                            detail: "Check the News & Calendar tab for HIGH impact releases that may increase volatility."
                        )

                    case .topBroker:
                        brokerCard(name: "IC Markets", spread: "From 0.0 pips", leverage: "Up to 1:500", badge: "RAW SPREAD")
                        brokerCard(name: "Pepperstone", spread: "From 0.1 pips", leverage: "Up to 1:400", badge: "FAST EXECUTION")
                        brokerCard(name: "XM Global", spread: "From 0.6 pips", leverage: "Up to 1:888", badge: "LOW DEPOSIT")

                    case .helpSupport:
                        VStack(alignment: .leading, spacing: 10) {
                            Label("Telegram Live Chat", systemImage: "paperplane.fill")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(AppColors.primaryGreen)
                            Text("Available Monday – Friday, 24 hours a day for signal questions and MT5 auto-copy guidance.")
                                .font(AppTypography.body)
                                .foregroundStyle(AppColors.secondaryText)
                        }
                        .fintechCard()

                        VStack(alignment: .leading, spacing: 10) {
                            Label("Email Support", systemImage: "envelope.fill")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(AppColors.royalGold)
                            Text("support@moneyminer-app.example")
                                .font(AppTypography.bodyMedium)
                                .foregroundStyle(AppColors.primaryText)
                        }
                        .fintechCard()

                    case .aboutUs:
                        VStack(alignment: .leading, spacing: 12) {
                            HStack(spacing: 12) {
                                CandlestickLogoView(size: 56, cornerRadius: 15)
                                VStack(alignment: .leading, spacing: 3) {
                                    MoneyMinerWordmark(fontSize: 18, weight: .bold)
                                    Text("Forex Signals & Trading Tools")
                                        .font(AppTypography.caption)
                                        .foregroundStyle(AppColors.secondaryText)
                                    Text("Version 4.5.2 • Mine Trading Opportunities.")
                                        .font(.system(size: 11, weight: .semibold))
                                        .foregroundStyle(AppColors.primaryGreen)
                                }
                            }

                            Text("MoneyMiner empowers currency and gold traders with institutional-grade market signals, macroeconomic schedules, and fast position calculators in one royal-inspired dark fintech workspace.")
                                .font(AppTypography.body)
                                .foregroundStyle(AppColors.secondaryText)
                                .lineSpacing(3)
                        }
                        .fintechCard(borderColor: AppColors.goldBorder)
                    }
                }
                .padding(AppMetrics.screenPadding)
            }
            .background(AppColors.mainBackground)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundStyle(AppColors.primaryGreen)
                }
            }
        }
    }

    private var title: String {
        switch sheetType {
        case .userManual: return "User Manual"
        case .topBroker: return "Top Brokers"
        case .helpSupport: return "Help & Support"
        case .aboutUs: return "About Us"
        }
    }

    private func manualCard(step: String, detail: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(step)
                .font(AppTypography.cardTitle)
                .foregroundStyle(AppColors.primaryGreen)
            Text(detail)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.secondaryText)
                .lineSpacing(3)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .fintechCard()
    }

    private func brokerCard(name: String, spread: String, leverage: String, badge: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(name)
                    .font(AppTypography.cardTitle)
                    .foregroundStyle(AppColors.primaryText)
                Spacer()
                Text(badge)
                    .font(AppTypography.badge)
                    .foregroundStyle(AppColors.primaryGreen)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(AppColors.darkGreen)
                    .clipShape(Capsule())
            }
            HStack {
                Text("Spreads: \(spread)")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.secondaryText)
                Spacer()
                Text("Leverage: \(leverage)")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.secondaryText)
            }
        }
        .fintechCard()
    }
}
