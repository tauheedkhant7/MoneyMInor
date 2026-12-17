import SwiftUI

struct AppToolbarActions: ToolbarContent {
    @Bindable var appViewModel: AppViewModel
    var showsNotifications: Bool = false
    var showsPremium: Bool = false

    var body: some ToolbarContent {
        if showsNotifications {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    appViewModel.showNotificationsSheet = true
                } label: {
                    Image(systemName: appViewModel.unreadNotificationsCount > 0 ? "bell.badge" : "bell")
                }
                .accessibilityLabel("Notifications")
            }
        }

        if showsPremium {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    appViewModel.showPremiumScreen = true
                } label: {
                    Image(systemName: "crown")
                        .foregroundStyle(AppColors.royalGold)
                }
                .accessibilityLabel("Premium")
            }
        }

        ToolbarItem(placement: .topBarTrailing) {
            Menu {
                Button {
                    appViewModel.showSettingsScreen = true
                } label: {
                    Label("Settings", systemImage: "gearshape")
                }

                Button {
                    appViewModel.showPremiumScreen = true
                } label: {
                    Label("Premium", systemImage: "crown")
                }

                Button {
                    appViewModel.activeDrawerSheet = .userManual
                } label: {
                    Label("User Manual", systemImage: "book")
                }

                Button {
                    appViewModel.activeDrawerSheet = .helpSupport
                } label: {
                    Label("Help & Support", systemImage: "questionmark.circle")
                }

                Button {
                    appViewModel.activeDrawerSheet = .topBroker
                } label: {
                    Label("Top Broker", systemImage: "building.2")
                }

                Button {
                    appViewModel.activeDrawerSheet = .aboutUs
                } label: {
                    Label("About MoneyMiner", systemImage: "info.circle")
                }

                ShareLink(
                    item: "https://apps.apple.com",
                    subject: Text("MoneyMiner — Forex Signals & Trading Tools")
                ) {
                    Label("Share App", systemImage: "square.and.arrow.up")
                }
            } label: {
                Image(systemName: "ellipsis.circle")
            }
            .accessibilityLabel("More options")
        }
    }
}
