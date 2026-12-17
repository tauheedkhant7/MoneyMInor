import Foundation

enum CandleTimeframe: String, Codable, CaseIterable, Identifiable {
    case m1 = "1 minute"
    case m5 = "5 minutes"
    case m15 = "15 minutes"
    case h1 = "1 hour"
    case h4 = "4 hours"
    case d1 = "1 day"

    var id: String { rawValue }

    var interval: TimeInterval {
        switch self {
        case .m1: 60
        case .m5: 5 * 60
        case .m15: 15 * 60
        case .h1: 60 * 60
        case .h4: 4 * 60 * 60
        case .d1: 24 * 60 * 60
        }
    }
}

enum MarketDataSource: String, Codable {
    case demonstration
    case historical
    case live

    var displayName: String {
        switch self {
        case .demonstration: "Demonstration data"
        case .historical: "Historical data"
        case .live: "Live market data"
        }
    }
}

struct Candle: Identifiable, Hashable {
    let timestamp: Date
    let instrument: String
    let timeframe: CandleTimeframe
    let open: Double
    let high: Double
    let low: Double
    let close: Double
    let volume: Double?
    let spreadPips: Double?
    let isClosed: Bool
    let source: MarketDataSource

    var id: Date { timestamp }

    var isValidOHLC: Bool {
        open.isFinite && high.isFinite && low.isFinite && close.isFinite
            && open > 0 && high > 0 && low > 0 && close > 0
            && high >= max(open, close)
            && low <= min(open, close)
            && high >= low
            && (volume.map { $0.isFinite && $0 >= 0 } ?? true)
    }
}
