import Foundation
import SwiftUI

enum MainTab: String, CaseIterable, Identifiable {
    case home = "Home"
    case signals = "Signals"
    case news = "News"
    case tools = "Tools"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .home: return "house.fill"
        case .signals: return "chart.bar.fill"
        case .news: return "newspaper.fill"
        case .tools: return "wrench.and.screwdriver.fill"
        }
    }
}

enum DrawerSheet: String, Identifiable {
    case userManual
    case topBroker
    case helpSupport
    case aboutUs

    var id: String { rawValue }
}

@Observable
final class AppViewModel {
    var showSplash: Bool = true
    var selectedTab: MainTab = .home
    var isVIPActive: Bool = false
    var accountRiskPercentage: Double = UserDefaults.standard.object(forKey: "accountRiskPercentage") as? Double ?? 1 {
        didSet {
            UserDefaults.standard.set(accountRiskPercentage, forKey: "accountRiskPercentage")
        }
    }

    // Shared Modal Presentations
    var showPremiumScreen: Bool = false
    var showSettingsScreen: Bool = false
    var showNotificationsSheet: Bool = false
    var activeDrawerSheet: DrawerSheet?
    var selectedSignalForDetail: ForexSignal?
    var selectedSignalAnalysis: SignalAnalysisResult?

    // Notifications
    var notifications: [AppNotification] = MockDataService.initialNotifications

    var unreadNotificationsCount: Int {
        notifications.filter { !$0.isRead }.count
    }

    // Settings Preferences
    var signalAlertsEnabled: Bool = true
    var newsAlertsEnabled: Bool = true
    var priceTargetAlertsEnabled: Bool = true
    var soundAndHapticsEnabled: Bool = true
    var defaultAccountCurrency: String = "USD"
    var use24HourTime: Bool = false

    func completeSplash() {
        withAnimation(.easeInOut(duration: 0.45)) {
            showSplash = false
        }
    }

    func markAllNotificationsRead() {
        for index in notifications.indices {
            notifications[index].isRead = true
        }
    }
}
