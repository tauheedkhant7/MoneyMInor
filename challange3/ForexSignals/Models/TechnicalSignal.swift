import Foundation

enum TechnicalSignalAction: String, Codable {
    case buy = "BUY"
    case sell = "SELL"
    case hold = "HOLD"
}

enum TrendBias: String, Codable {
    case bullish = "Bullish"
    case bearish = "Bearish"
    case neutral = "Unclear"
}

struct SignalAnalysisResult: Identifiable, Hashable {
    var id: String { "\(instrument)-\(timeframe.rawValue)-\(evaluatedAt.timeIntervalSince1970)" }

    let instrument: String
    let timeframe: CandleTimeframe
    let action: TechnicalSignalAction
    let trend: TrendBias
    let confirmations: Int
    let confirmationDetails: [String]
    let confirmationStates: [Bool?]
    let rejectionReasons: [String]
    let indicators: IndicatorSnapshot?
    let entryPrice: Double?
    let stopLoss: Double?
    let takeProfit: Double?
    let riskRewardRatio: Double?
    let estimatedPositionLots: Double?
    let estimatedRiskAmount: Double?
    let evaluatedAt: Date
    let dataSource: MarketDataSource
    let isStale: Bool

    var signalStrengthTitle: String {
        switch confirmations {
        case 3: "Strong technical agreement"
        case 2: "Moderate technical agreement"
        default: "Insufficient confirmation"
        }
    }

    var signalStrength: String {
        "\(confirmations)/3"
    }
}
