import SwiftUI

struct TradingSessionsScreen: View {
    @Bindable var viewModel: ToolsViewModel

    private var currentUTCHour: Int {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0) ?? .current
        return calendar.component(.hour, from: Date())
    }

    private var formattedClock: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        formatter.timeZone = viewModel.showUTCTime ? TimeZone(secondsFromGMT: 0) : .current
        return formatter.string(from: Date()) + (viewModel.showUTCTime ? " UTC" : " Local")
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                // Clock & Timezone Toggle Card
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("CURRENT MARKET TIME")
                            .font(AppTypography.sectionTitle)
                            .foregroundStyle(AppColors.secondaryText)
                        Text(formattedClock)
                            .font(.system(size: 24, weight: .bold, design: .rounded).monospacedDigit())
                            .foregroundStyle(AppColors.primaryText)
                    }

                    Spacer()

                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            viewModel.showUTCTime.toggle()
                        }
                    } label: {
                        Text(viewModel.showUTCTime ? "UTC" : "LOCAL")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(AppColors.primaryGreen)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(AppColors.darkGreen)
                            .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                }
                .fintechCard()

                // Overlap Notice
                let londonOpen = viewModel.tradingSessions[2].isOpen(atUTC: currentUTCHour)
                let nyOpen = viewModel.tradingSessions[3].isOpen(atUTC: currentUTCHour)
                if londonOpen && nyOpen {
                    NoticeCard(
                        title: "High Liquidity Overlap",
                        message: "London and New York sessions are currently overlapping (13:00 – 17:00 UTC), typically producing the tightest spreads and strongest price movement."
                    )
                }

                // Session Cards
                ForEach(viewModel.tradingSessions) { session in
                    let isOpen = session.isOpen(atUTC: currentUTCHour)
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 12) {
                            Text(session.flag)
                                .font(.system(size: 28))
                                .frame(width: 44, height: 44)
                                .background(AppColors.secondaryBackground)
                                .clipShape(Circle())

                            VStack(alignment: .leading, spacing: 3) {
                                Text(session.name)
                                    .font(AppTypography.cardTitle)
                                    .foregroundStyle(AppColors.primaryText)
                                Text(session.formattedHours(useUTC: viewModel.showUTCTime))
                                    .font(AppTypography.caption)
                                    .foregroundStyle(AppColors.secondaryText)
                            }

                            Spacer()

                            HStack(spacing: 5) {
                                Circle()
                                    .fill(isOpen ? AppColors.primaryGreen : AppColors.secondaryText)
                                    .frame(width: 7, height: 7)
                                Text(isOpen ? "OPEN" : "CLOSED")
                                    .font(AppTypography.badge)
                            }
                            .foregroundStyle(isOpen ? AppColors.primaryGreen : AppColors.secondaryText)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(isOpen ? AppColors.darkGreen : AppColors.secondaryBackground)
                            .clipShape(Capsule())
                        }

                        Divider().overlay(AppColors.borderColor)

                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Volatility")
                                    .font(.system(size: 11, weight: .medium))
                                    .foregroundStyle(AppColors.secondaryText)
                                Text(session.volatility)
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundStyle(AppColors.primaryText)
                            }

                            Spacer()

                            HStack(spacing: 6) {
                                ForEach(session.majorPairs, id: \.self) { pair in
                                    Text(pair)
                                        .font(.system(size: 11, weight: .bold))
                                        .foregroundStyle(AppColors.secondaryText)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(AppColors.secondaryBackground)
                                        .clipShape(Capsule())
                                }
                            }
                        }
                    }
                    .fintechCard(
                        borderColor: isOpen ? AppColors.primaryGreen.opacity(0.65) : AppColors.borderColor
                    )
                }
            }
            .padding(AppMetrics.screenPadding)
        }
        .background(AppColors.mainBackground)
        .navigationTitle("Trading Sessions")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(AppColors.mainBackground, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}
