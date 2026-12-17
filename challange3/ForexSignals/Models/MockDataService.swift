import Foundation
import SwiftUI

enum MockDataService {
    static let activeSignals: [ForexSignal] = [
        ForexSignal(
            pair: "CADJPY",
            description: "Canadian Dollar / Japanese Yen",
            baseCode: "CAD",
            quoteCode: "JPY",
            direction: .buy,
            entryPrice: "112.149",
            stopLoss: "111.550",
            takeProfit1: "112.650",
            takeProfit2: "113.100",
            takeProfit3: "113.600",
            riskLevel: .medium,
            status: .active,
            openedAt: "14 Dec, 02:38 PM",
            livePL: -24,
            marketIndicator: "Demo Market"
        ),
        ForexSignal(
            pair: "CADCHF",
            description: "Canadian Dollar / Swiss Franc",
            baseCode: "CAD",
            quoteCode: "CHF",
            direction: .buy,
            entryPrice: "0.62410",
            stopLoss: "0.61950",
            takeProfit1: "0.62850",
            takeProfit2: "0.63200",
            takeProfit3: "0.63650",
            riskLevel: .low,
            status: .active,
            openedAt: "11 Dec, 10:02 AM",
            livePL: 283,
            marketIndicator: "Demo Market"
        ),
        ForexSignal(
            pair: "EURCHF",
            description: "Euro / Swiss Franc",
            baseCode: "EUR",
            quoteCode: "CHF",
            direction: .buy,
            entryPrice: "0.92840",
            stopLoss: "0.92300",
            takeProfit1: "0.93350",
            takeProfit2: "0.93780",
            takeProfit3: "0.94200",
            riskLevel: .low,
            status: .active,
            openedAt: "10 Dec, 08:03 AM",
            livePL: 399,
            marketIndicator: "Demo Market"
        )
    ]

    static let closedSignals: [ForexSignal] = [
        ForexSignal(
            pair: "XAUUSD",
            description: "Gold / US Dollar",
            baseCode: "XAU",
            quoteCode: "USD",
            direction: .buy,
            entryPrice: "2648.50",
            stopLoss: "2636.00",
            takeProfit1: "2660.00",
            takeProfit2: "2672.00",
            takeProfit3: "2685.00",
            riskLevel: .medium,
            status: .closed,
            openedAt: "14 Dec, 09:58 AM",
            closedAt: "14 Dec, 02:13 PM",
            livePL: 145,
            marketIndicator: "Closed • TP Hit"
        ),
        ForexSignal(
            pair: "CHFJPY",
            description: "Swiss Franc / Japanese Yen",
            baseCode: "CHF",
            quoteCode: "JPY",
            direction: .sell,
            entryPrice: "173.420",
            stopLoss: "174.100",
            takeProfit1: "172.800",
            takeProfit2: "172.300",
            takeProfit3: "171.850",
            riskLevel: .medium,
            status: .closed,
            openedAt: "11 Dec, 09:40 AM",
            closedAt: "11 Dec, 10:43 AM",
            livePL: 112,
            marketIndicator: "Closed • TP Hit"
        ),
        ForexSignal(
            pair: "XAUUSD",
            description: "Gold / US Dollar",
            baseCode: "XAU",
            quoteCode: "USD",
            direction: .sell,
            entryPrice: "2655.20",
            stopLoss: "2665.00",
            takeProfit1: "2644.00",
            takeProfit2: "2635.00",
            takeProfit3: "2625.00",
            riskLevel: .high,
            status: .closed,
            openedAt: "11 Dec, 07:08 AM",
            closedAt: "11 Dec, 07:33 AM",
            livePL: 94,
            marketIndicator: "Closed • TP Hit"
        )
    ]

    static let economicEvents: [EconomicEvent] = [
        EconomicEvent(
            title: "G20 Summit",
            countryName: "United States",
            countryFlag: "🇺🇸",
            currencyCode: "USD",
            impact: .high,
            dateSection: "Monday, 14 Dec",
            time: "08:00 AM",
            actual: nil,
            forecast: nil,
            previous: nil,
            rangeTag: .today
        ),
        EconomicEvent(
            title: "Inflation Rate YoY",
            countryName: "Jordan",
            countryFlag: "🇯🇴",
            currencyCode: "JOD",
            impact: .medium,
            dateSection: "Monday, 14 Dec",
            time: "10:30 AM",
            actual: "3.61%",
            forecast: "3.2%",
            previous: "2.93%",
            rangeTag: .today
        ),
        EconomicEvent(
            title: "Inflation Rate MoM",
            countryName: "Jordan",
            countryFlag: "🇯🇴",
            currencyCode: "JOD",
            impact: .low,
            dateSection: "Monday, 14 Dec",
            time: "10:30 AM",
            actual: "0.34%",
            forecast: "-0.1%",
            previous: "0.26%",
            rangeTag: .today
        ),
        EconomicEvent(
            title: "10-Year KTB Auction",
            countryName: "South Korea",
            countryFlag: "🇰🇷",
            currencyCode: "KRW",
            impact: .low,
            dateSection: "Monday, 14 Dec",
            time: "01:15 PM",
            actual: "3.64%",
            forecast: nil,
            previous: "3.985%",
            rangeTag: .today
        ),
        EconomicEvent(
            title: "Unemployment Rate",
            countryName: "United Kingdom",
            countryFlag: "🇬🇧",
            currencyCode: "GBP",
            impact: .high,
            dateSection: "Tuesday, 15 Dec",
            time: "07:00 AM",
            actual: nil,
            forecast: "4.3%",
            previous: "4.3%",
            rangeTag: .thisWeek
        ),
        EconomicEvent(
            title: "ZEW Economic Sentiment",
            countryName: "Euro Area",
            countryFlag: "🇪🇺",
            currencyCode: "EUR",
            impact: .medium,
            dateSection: "Tuesday, 15 Dec",
            time: "10:00 AM",
            actual: nil,
            forecast: "11.4",
            previous: "12.5",
            rangeTag: .thisWeek
        ),
        EconomicEvent(
            title: "FOMC Interest Rate Decision",
            countryName: "United States",
            countryFlag: "🇺🇸",
            currencyCode: "USD",
            impact: .high,
            dateSection: "Wednesday, 16 Dec",
            time: "07:00 PM",
            actual: nil,
            forecast: "4.25%",
            previous: "4.50%",
            rangeTag: .upcoming
        )
    ]

    static let newsItems: [NewsItem] = [
        NewsItem(
            headline: "Bay Street May Open On Positive Note",
            summary: "Canadian equities are poised for a firmer start as energy and financial futures advance ahead of key North American inflation releases.",
            publishedAt: "18 mins ago",
            category: "North America",
            source: "Market Pulse"
        ),
        NewsItem(
            headline: "UK Stocks Turning In Mixed Performance",
            summary: "London benchmarks traded unevenly in mid-day action as gains in defensive healthcare shares offset modest pullbacks across mining names.",
            publishedAt: "42 mins ago",
            category: "Europe",
            source: "London Desk"
        ),
        NewsItem(
            headline: "French Stocks Mixed As Investors Await Key Economic Events",
            summary: "The CAC 40 hovered near the flatline with institutional traders staying cautious before central bank policy remarks and Eurozone PMI figures.",
            publishedAt: "1 hour ago",
            category: "Eurozone",
            source: "FX Macro"
        ),
        NewsItem(
            headline: "Yen Steadies Near Key Support As Traders Weigh BoJ Outlook",
            summary: "USD/JPY and CAD/JPY saw measured two-way flow after bond yield spreads tightened slightly during the Tokyo and London overlap.",
            publishedAt: "2 hours ago",
            category: "Currencies",
            source: "Asia FX"
        ),
        NewsItem(
            headline: "Gold Consolidates Above $2,645 Ahead Of Central Bank Decisions",
            summary: "Spot bullion held steady as dollar momentum cooled, keeping precious metals traders focused on real yields and upcoming guidance.",
            publishedAt: "3 hours ago",
            category: "Commodities",
            source: "Metals Desk"
        )
    ]

    static let tools: [ToolItem] = [
        ToolItem(
            title: "Pip Calculator",
            description: "Calculate pips in seconds.",
            iconName: "function",
            iconColor: AppColors.primaryGreen,
            iconBackground: AppColors.darkGreen,
            destination: .pipCalculator
        ),
        ToolItem(
            title: "Lot Calculator",
            description: "Calculate lot size based on risk.",
            iconName: "scalemass.fill",
            iconColor: AppColors.brightGold,
            iconBackground: AppColors.darkGold,
            destination: .lotCalculator
        ),
        ToolItem(
            title: "Risk Calculator",
            description: "Calculate your risk amount.",
            iconName: "shield.lefthalf.filled",
            iconColor: AppColors.royalGold,
            iconBackground: AppColors.darkGold,
            destination: .riskCalculator
        ),
        ToolItem(
            title: "Trading Sessions",
            description: "Check all trading sessions time.",
            iconName: "clock.fill",
            iconColor: AppColors.primaryGreen,
            iconBackground: AppColors.darkGreen,
            destination: .tradingSessions
        ),
        ToolItem(
            title: "Economic Calendar",
            description: "Track important economic events.",
            iconName: "calendar.badge.clock",
            iconColor: AppColors.brightGold,
            iconBackground: AppColors.darkGold,
            destination: .economicCalendar
        ),
        ToolItem(
            title: "Currency Strength",
            description: "See real-time currency strength.",
            iconName: "chart.line.uptrend.xyaxis",
            iconColor: AppColors.primaryGreen,
            iconBackground: AppColors.darkGreen,
            destination: .currencyStrength
        )
    ]

    static let tradingSessions: [TradingSessionInfo] = [
        TradingSessionInfo(
            name: "Sydney Session",
            city: "Sydney",
            flag: "🇦🇺",
            openHourUTC: 21,
            closeHourUTC: 6,
            volatility: "Low – Moderate",
            majorPairs: ["AUDUSD", "NZDUSD", "AUDJPY"]
        ),
        TradingSessionInfo(
            name: "Tokyo Session",
            city: "Tokyo",
            flag: "🇯🇵",
            openHourUTC: 0,
            closeHourUTC: 9,
            volatility: "Moderate",
            majorPairs: ["USDJPY", "EURJPY", "CADJPY"]
        ),
        TradingSessionInfo(
            name: "London Session",
            city: "London",
            flag: "🇬🇧",
            openHourUTC: 8,
            closeHourUTC: 17,
            volatility: "High",
            majorPairs: ["EURUSD", "GBPUSD", "EURCHF"]
        ),
        TradingSessionInfo(
            name: "New York Session",
            city: "New York",
            flag: "🇺🇸",
            openHourUTC: 13,
            closeHourUTC: 22,
            volatility: "Very High",
            majorPairs: ["EURUSD", "XAUUSD", "USDCAD"]
        )
    ]

    static let currencyStrengths: [CurrencyStrengthEntry] = [
        CurrencyStrengthEntry(code: "EUR", name: "Euro", flag: "🇪🇺", score: 8.2, changePercent: 0.64),
        CurrencyStrengthEntry(code: "CAD", name: "Canadian Dollar", flag: "🇨🇦", score: 7.6, changePercent: 0.42),
        CurrencyStrengthEntry(code: "USD", name: "US Dollar", flag: "🇺🇸", score: 6.9, changePercent: 0.18),
        CurrencyStrengthEntry(code: "GBP", name: "British Pound", flag: "🇬🇧", score: 6.1, changePercent: -0.09),
        CurrencyStrengthEntry(code: "AUD", name: "Australian Dollar", flag: "🇦🇺", score: 5.4, changePercent: 0.11),
        CurrencyStrengthEntry(code: "NZD", name: "New Zealand Dollar", flag: "🇳🇿", score: 4.7, changePercent: -0.22),
        CurrencyStrengthEntry(code: "JPY", name: "Japanese Yen", flag: "🇯🇵", score: 3.4, changePercent: -0.58),
        CurrencyStrengthEntry(code: "CHF", name: "Swiss Franc", flag: "🇨🇭", score: 2.8, changePercent: -0.71)
    ]

    static let initialNotifications: [AppNotification] = [
        AppNotification(
            title: "New BUY Signal: CADJPY",
            message: "Entry 112.149 • Signal Strength: Sample • Risk: Medium",
            time: "2h ago",
            icon: "arrow.up.right.circle.fill",
            accentColor: AppColors.primaryGreen,
            isRead: false
        ),
        AppNotification(
            title: "TP Hit on XAUUSD BUY",
            message: "Signal closed at 02:13 PM with +145 pips profit.",
            time: "3h ago",
            icon: "checkmark.seal.fill",
            accentColor: AppColors.vipGold,
            isRead: false
        ),
        AppNotification(
            title: "High Impact Event Today",
            message: "United States G20 Summit scheduled — expect elevated volatility.",
            time: "5h ago",
            icon: "exclamationmark.triangle.fill",
            accentColor: AppColors.warningOrange,
            isRead: true
        )
    ]
}
