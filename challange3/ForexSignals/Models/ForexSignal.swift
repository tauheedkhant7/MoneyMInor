import Foundation
import SwiftUI

enum SignalDirection: String, Codable, CaseIterable {
    case buy = "BUY"
    case sell = "SELL"

    var color: Color {
        switch self {
        case .buy: return AppColors.primaryGreen
        case .sell: return AppColors.sellRed
        }
    }

    var badgeBackground: Color {
        switch self {
        case .buy: return AppColors.darkGreen
        case .sell: return AppColors.darkRed
        }
    }

    var iconName: String {
        switch self {
        case .buy: return "arrow.up.right"
        case .sell: return "arrow.down.right"
        }
    }
}

enum SignalStatus: String, Codable, CaseIterable {
    case active = "ACTIVE"
    case closed = "CLOSED"

    var color: Color {
        switch self {
        case .active: return AppColors.primaryGreen
        case .closed: return AppColors.secondaryText
        }
    }
}

enum RiskLevel: String, Codable, CaseIterable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"

    var color: Color {
        switch self {
        case .low: return AppColors.primaryGreen
        case .medium: return AppColors.warningOrange
        case .high: return AppColors.sellRed
        }
    }
}

struct ForexSignal: Identifiable, Hashable {
    let id: UUID
    let pair: String
    let description: String
    let baseCode: String
    let quoteCode: String
    let direction: SignalDirection
    let entryPrice: String
    let stopLoss: String
    let takeProfit1: String
    let takeProfit2: String
    let takeProfit3: String
    let riskLevel: RiskLevel
    let confirmations: Int?
    let timeframe: CandleTimeframe?
    let technicalExplanations: [String]
    let source: MarketDataSource
    let status: SignalStatus
    let openedAt: String
    let closedAt: String?
    let livePL: Int?
    let marketIndicator: String

    init(
        id: UUID = UUID(),
        pair: String,
        description: String,
        baseCode: String,
        quoteCode: String,
        direction: SignalDirection,
        entryPrice: String,
        stopLoss: String = "-",
        takeProfit1: String = "-",
        takeProfit2: String = "-",
        takeProfit3: String = "-",
        riskLevel: RiskLevel,
        confirmations: Int? = nil,
        timeframe: CandleTimeframe? = nil,
        technicalExplanations: [String] = [],
        source: MarketDataSource = .demonstration,
        status: SignalStatus,
        openedAt: String,
        closedAt: String? = nil,
        livePL: Int? = nil,
        marketIndicator: String = "Market Open"
    ) {
        self.id = id
        self.pair = pair
        self.description = description
        self.baseCode = baseCode
        self.quoteCode = quoteCode
        self.direction = direction
        self.entryPrice = entryPrice
        self.stopLoss = stopLoss
        self.takeProfit1 = takeProfit1
        self.takeProfit2 = takeProfit2
        self.takeProfit3 = takeProfit3
        self.riskLevel = riskLevel
        self.confirmations = confirmations
        self.timeframe = timeframe
        self.technicalExplanations = technicalExplanations
        self.source = source
        self.status = status
        self.openedAt = openedAt
        self.closedAt = closedAt
        self.livePL = livePL
        self.marketIndicator = marketIndicator
    }

    var signalStrengthText: String {
        confirmations.map { "\($0)/3" } ?? "Sample"
    }

    var formattedPL: String {
        guard let livePL else { return "--" }
        return livePL > 0 ? "+\(livePL)" : "\(livePL)"
    }

    var plColor: Color {
        guard let livePL else { return AppColors.secondaryText }
        if livePL > 0 { return AppColors.primaryGreen }
        if livePL < 0 { return AppColors.sellRed }
        return AppColors.secondaryText
    }
}
