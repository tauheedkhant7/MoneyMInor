import SwiftUI

struct HomeScreen: View {
    @Bindable var appViewModel: AppViewModel
    @Bindable var signalsViewModel: SignalsViewModel

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: AppMetrics.sectionSpacing) {
                ViewThatFits(in: .horizontal) {
                    statsRow
                    VStack(spacing: 10) {
                        todaySignalsCard
                        weeklyWinRateCard
                        openTradesCard
                    }
                }

                HStack(spacing: 12) {
                    Image(systemName: "crown.fill")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(AppColors.royalGold)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("MoneyMiner Premium")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(AppColors.primaryText)
                        Text("Explore member features")
                            .font(.caption)
                            .foregroundStyle(AppColors.secondaryText)
                    }
                    Spacer(minLength: 4)
                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(AppColors.secondaryText)
                }
                .padding(14)
                .background(AppColors.secondaryBackground, in: RoundedRectangle(cornerRadius: 16))
                .contentShape(Rectangle())
                .onTapGesture {
                    appViewModel.showPremiumScreen = true
                }
                .accessibilityElement(children: .combine)
                .accessibilityAddTraits(.isButton)
                .accessibilityHint("Opens Premium features")

                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Latest Signals")
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(AppColors.primaryText)
                        Spacer()
                        Button("See All") {
                            appViewModel.selectedTab = .signals
                        }
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppColors.primaryGreen)
                    }

                    Text("Demonstration data · not live market signals")
                        .font(.caption)
                        .foregroundStyle(AppColors.secondaryText)

                    ForEach(signalsViewModel.activeSignals.prefix(3)) { signal in
                        SignalCard(signal: signal, showExtendedDetails: true) {
                            appViewModel.selectedSignalForDetail = signal
                        }
                    }
                }
            }
            .padding(.horizontal, AppMetrics.screenPadding)
            .padding(.top, 12)
            .padding(.bottom, 24)
        }
        .background(AppColors.mainBackground)
        .navigationTitle("Overview")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            AppToolbarActions(
                appViewModel: appViewModel,
                showsNotifications: true,
                showsPremium: true
            )
        }
    }

    private var statsRow: some View {
        HStack(spacing: 10) {
            todaySignalsCard
            weeklyWinRateCard
            openTradesCard
        }
    }

    private var todaySignalsCard: some View {
        StatisticCard(
            title: "Today's Signals",
            value: "\(signalsViewModel.todaySignalsCount)",
            accentColor: AppColors.primaryText,
            iconName: "bolt.fill"
        )
    }

    private var weeklyWinRateCard: some View {
        StatisticCard(
            title: "Weekly Win Rate",
            value: signalsViewModel.weeklyWinRate,
            accentColor: AppColors.primaryGreen,
            iconName: "checkmark.circle.fill"
        )
    }

    private var openTradesCard: some View {
        StatisticCard(
            title: "Open Trades",
            value: "\(signalsViewModel.openTradesCount)",
            accentColor: AppColors.brightGold,
            iconName: "chart.line.uptrend.xyaxis"
        )
    }
}
