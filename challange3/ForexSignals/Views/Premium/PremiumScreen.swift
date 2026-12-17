import SwiftUI

struct PremiumScreen: View {
    enum VIPPlan: String, CaseIterable, Identifiable {
        case monthly = "Monthly"
        case quarterly = "Quarterly"
        case annual = "Annual"

        var id: String { rawValue }

        var price: String {
            switch self {
            case .monthly: return "$29.99"
            case .quarterly: return "$69.99"
            case .annual: return "$199.99"
            }
        }

        var cadence: String {
            switch self {
            case .monthly: return "/ month"
            case .quarterly: return "/ 3 months"
            case .annual: return "/ year"
            }
        }

        var badge: String? {
            switch self {
            case .monthly: return nil
            case .quarterly: return "POPULAR"
            case .annual: return "BEST VALUE • SAVE 44%"
            }
        }
    }

    @Bindable var appViewModel: AppViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var selectedPlan: VIPPlan = .annual
    @State private var showPurchaseSuccess: Bool = false

    private let features: [(icon: String, title: String, subtitle: String)] = [
        ("bolt.fill", "Instant VIP Signals", "Receive live Buy/Sell entries before public release."),
        ("checkmark.shield.fill", "Premium Trading Experience", "Unlock exclusive features and member benefits."),
        ("chart.line.uptrend.xyaxis", "Gold (XAUUSD) & Major Pairs", "Full TP1, TP2, TP3 and Stop Loss precision levels."),
        ("paperplane.fill", "Priority Telegram Support", "Dedicated MT5 copy-trading setup assistance.")
    ]

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {
                    // Hero Banner
                    VStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(AppColors.vipGold.opacity(0.18))
                                .frame(width: 76, height: 76)
                            Image(systemName: "crown.fill")
                                .font(.system(size: 34, weight: .bold))
                                .foregroundStyle(AppColors.vipGold)
                        }

                        HStack(spacing: 8) {
                            MoneyMinerWordmark(fontSize: 25, weight: .bold)
                            Text("VIP")
                                .font(.system(size: 13, weight: .heavy))
                                .foregroundStyle(AppColors.mainBackground)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 3)
                                .background(AppColors.brightGold)
                                .clipShape(Capsule())
                        }

                        Text("Unlock institutional-grade signals, zero ads, and priority trade alerts.")
                            .font(AppTypography.body)
                            .foregroundStyle(AppColors.secondaryText)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.vertical, 10)

                    // Benefits Card
                    VStack(alignment: .leading, spacing: 14) {
                        ForEach(features, id: \.title) { feature in
                            HStack(alignment: .top, spacing: 12) {
                                Image(systemName: feature.icon)
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundStyle(AppColors.vipGold)
                                    .frame(width: 30, height: 30)
                                    .background(AppColors.vipGold.opacity(0.15))
                                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(feature.title)
                                        .font(.system(size: 14.5, weight: .bold))
                                        .foregroundStyle(AppColors.primaryText)
                                    Text(feature.subtitle)
                                        .font(AppTypography.caption)
                                        .foregroundStyle(AppColors.secondaryText)
                                }
                                Spacer()
                            }
                        }
                    }
                    .fintechCard()

                    // Subscription Plans
                    VStack(spacing: 10) {
                        ForEach(VIPPlan.allCases) { plan in
                            let isSelected = selectedPlan == plan
                            Button {
                                withAnimation(.easeInOut(duration: 0.18)) {
                                    selectedPlan = plan
                                }
                            } label: {
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        HStack(spacing: 8) {
                                            Text(plan.rawValue)
                                                .font(.system(size: 16, weight: .bold))
                                                .foregroundStyle(AppColors.primaryText)

                                            if let badge = plan.badge {
                                                Text(badge)
                                                    .font(.system(size: 9.5, weight: .heavy))
                                                    .foregroundStyle(AppColors.mainBackground)
                                                    .padding(.horizontal, 7)
                                                    .padding(.vertical, 3)
                                                    .background(AppColors.vipGold)
                                                    .clipShape(Capsule())
                                            }
                                        }

                                        Text("Cancel anytime • Instant access")
                                            .font(.system(size: 11.5))
                                            .foregroundStyle(AppColors.secondaryText)
                                    }

                                    Spacer()

                                    VStack(alignment: .trailing, spacing: 1) {
                                        Text(plan.price)
                                            .font(.system(size: 18, weight: .bold, design: .rounded))
                                            .foregroundStyle(isSelected ? AppColors.vipGold : AppColors.primaryText)
                                        Text(plan.cadence)
                                            .font(.system(size: 11))
                                            .foregroundStyle(AppColors.secondaryText)
                                    }
                                }
                                .fintechCard(
                                    backgroundColor: isSelected ? AppColors.vipGold.opacity(0.08) : AppColors.cardBackground,
                                    borderColor: isSelected ? AppColors.vipGold : AppColors.borderColor,
                                    cornerRadius: 18,
                                    padding: 15
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    // Subscribe CTA
                    Button {
                        appViewModel.isVIPActive = true
                        showPurchaseSuccess = true
                    } label: {
                        Text(appViewModel.isVIPActive ? "VIP Membership Active" : "Upgrade to VIP • \(selectedPlan.price)")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(AppColors.mainBackground)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    colors: [AppColors.vipGold, AppColors.vipGoldDark],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    }
                    .disabled(appViewModel.isVIPActive)

                    Text("Mock subscription preview — no real payment is processed.")
                        .font(.system(size: 11.5))
                        .foregroundStyle(AppColors.secondaryText)
                }
                .padding(AppMetrics.screenPadding)
            }
            .background(AppColors.mainBackground)
            .navigationTitle("Go VIP")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") { dismiss() }
                        .foregroundStyle(AppColors.primaryGreen)
                }
            }
            .alert("Welcome to VIP", isPresented: $showPurchaseSuccess) {
                Button("Continue") { dismiss() }
            } message: {
                Text("Your VIP plan (\(selectedPlan.rawValue)) is now active in this preview and all ads have been removed.")
            }
        }
    }
}
