import SwiftUI

struct SettingsScreen: View {
    @Bindable var appViewModel: AppViewModel
    @Bindable var signalsViewModel: SignalsViewModel
    @Binding var appearanceRawValue: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 16) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("APPEARANCE")
                            .font(AppTypography.sectionTitle)
                            .foregroundStyle(AppColors.secondaryText)

                        Picker("Appearance", selection: $appearanceRawValue) {
                            ForEach(AppearancePreference.allCases) { appearance in
                                Text(appearance.title).tag(appearance.rawValue)
                            }
                        }
                        .pickerStyle(.menu)
                        .tint(AppColors.primaryGreen)
                    }
                    .fintechCard()

                    // Notifications Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("NOTIFICATIONS")
                            .font(AppTypography.sectionTitle)
                            .foregroundStyle(AppColors.secondaryText)

                        toggleRow(
                            title: "Live Signal Alerts",
                            subtitle: "Instant alerts when BUY/SELL signals open",
                            icon: "bell.badge.fill",
                            color: AppColors.primaryGreen,
                            isOn: $appViewModel.signalAlertsEnabled
                        )

                        Divider().overlay(AppColors.borderColor)

                        toggleRow(
                            title: "High-Impact News",
                            subtitle: "Economic calendar reminders before release",
                            icon: "calendar.badge.exclamationmark",
                            color: AppColors.warningOrange,
                            isOn: $appViewModel.newsAlertsEnabled
                        )

                        Divider().overlay(AppColors.borderColor)

                        toggleRow(
                            title: "Take Profit & SL Updates",
                            subtitle: "Get notified when targets are reached",
                            icon: "target",
                            color: AppColors.infoBlue,
                            isOn: $appViewModel.priceTargetAlertsEnabled
                        )

                        Divider().overlay(AppColors.borderColor)

                        toggleRow(
                            title: "Sound & Haptics",
                            subtitle: "Tactile feedback and alert chimes",
                            icon: "speaker.wave.2.fill",
                            color: AppColors.purpleAccent,
                            isOn: $appViewModel.soundAndHapticsEnabled
                        )
                    }
                    .fintechCard()

                    // Trading Preferences
                    VStack(alignment: .leading, spacing: 12) {
                        Text("PREFERENCES")
                            .font(AppTypography.sectionTitle)
                            .foregroundStyle(AppColors.secondaryText)

                        HStack {
                            Label("Account Currency", systemImage: "dollarsign.circle.fill")
                                .font(AppTypography.bodyMedium)
                                .foregroundStyle(AppColors.primaryText)
                            Spacer()
                            Picker("Currency", selection: $appViewModel.defaultAccountCurrency) {
                                Text("USD").tag("USD")
                                Text("EUR").tag("EUR")
                                Text("GBP").tag("GBP")
                            }
                            .tint(AppColors.primaryGreen)
                        }

                        Divider().overlay(AppColors.borderColor)

                        HStack {
                            Label("Risk per Trade", systemImage: "percent")
                                .font(AppTypography.bodyMedium)
                                .foregroundStyle(AppColors.primaryText)
                            Spacer()
                            Picker(
                                "Risk per Trade",
                                selection: Binding(
                                    get: { appViewModel.accountRiskPercentage },
                                    set: { value in
                                        appViewModel.accountRiskPercentage = value
                                        signalsViewModel.updateRiskPercentage(value)
                                    }
                                )
                            ) {
                                Text("0.5%").tag(0.5)
                                Text("1%").tag(1.0)
                                Text("2%").tag(2.0)
                            }
                            .labelsHidden()
                            .tint(AppColors.primaryGreen)
                            .accessibilityLabel("Risk per Trade")
                        }

                        Divider().overlay(AppColors.borderColor)

                        toggleRow(
                            title: "24-Hour Time Format",
                            subtitle: "Display market times in 24h format",
                            icon: "clock.fill",
                            color: AppColors.secondaryText,
                            isOn: $appViewModel.use24HourTime
                        )
                    }
                    .fintechCard()

                    // Account & Membership
                    VStack(alignment: .leading, spacing: 12) {
                        Text("MEMBERSHIP & APP")
                            .font(AppTypography.sectionTitle)
                            .foregroundStyle(AppColors.secondaryText)

                        HStack {
                            Text("Membership Status")
                                .font(AppTypography.body)
                                .foregroundStyle(AppColors.secondaryText)
                            Spacer()
                            Text(appViewModel.isVIPActive ? "VIP PRO" : "Free Plan")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundStyle(appViewModel.isVIPActive ? AppColors.vipGold : AppColors.primaryText)
                        }

                        Divider().overlay(AppColors.borderColor)

                        HStack {
                            Text("App Version")
                                .font(AppTypography.body)
                                .foregroundStyle(AppColors.secondaryText)
                            Spacer()
                            Text("4.5.2")
                                .font(AppTypography.numericSmall)
                                .foregroundStyle(AppColors.secondaryText)
                        }
                    }
                    .fintechCard()
                }
                .padding(AppMetrics.screenPadding)
            }
            .background(AppColors.mainBackground)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(AppColors.mainBackground, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundStyle(AppColors.primaryGreen)
                }
            }
        }
    }

    private func toggleRow(
        title: String,
        subtitle: String,
        icon: String,
        color: Color,
        isOn: Binding<Bool>
    ) -> some View {
        Toggle(isOn: isOn) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(color)
                    .frame(width: 28)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(AppTypography.bodyMedium)
                        .foregroundStyle(AppColors.primaryText)
                    Text(subtitle)
                        .font(.system(size: 11.5))
                        .foregroundStyle(AppColors.secondaryText)
                }
            }
        }
        .tint(AppColors.primaryGreen)
    }
}
