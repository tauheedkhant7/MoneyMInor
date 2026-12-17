import Foundation
import SwiftUI

enum ToolDestination: Hashable, Identifiable {
    case pipCalculator
    case lotCalculator
    case riskCalculator
    case tradingSessions
    case economicCalendar
    case currencyStrength

    var id: Self { self }
}

struct ToolItem: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let iconName: String
    let iconColor: Color
    let iconBackground: Color
    let destination: ToolDestination
}

struct TradingSessionInfo: Identifiable {
    let id = UUID()
    let name: String
    let city: String
    let flag: String
    let openHourUTC: Int
    let closeHourUTC: Int
    let volatility: String
    let majorPairs: [String]

    func isOpen(atUTC hour: Int) -> Bool {
        if openHourUTC < closeHourUTC {
            return hour >= openHourUTC && hour < closeHourUTC
        } else {
            // Wraps past midnight UTC (e.g., Sydney 21:00 -> 06:00)
            return hour >= openHourUTC || hour < closeHourUTC
        }
    }

    func formattedHours(useUTC: Bool) -> String {
        if useUTC {
            return String(format: "%02d:00 – %02d:00 UTC", openHourUTC, closeHourUTC)
        }
        let offset = TimeZone.current.secondsFromGMT() / 3600
        let localOpen = (openHourUTC + offset + 24) % 24
        let localClose = (closeHourUTC + offset + 24) % 24
        return String(format: "%02d:00 – %02d:00 Local", localOpen, localClose)
    }
}

struct CurrencyStrengthEntry: Identifiable {
    let id = UUID()
    let code: String
    let name: String
    let flag: String
    let score: Double // 0.0 ... 10.0
    let changePercent: Double
}

struct AppNotification: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let time: String
    let icon: String
    let accentColor: Color
    var isRead: Bool
}
