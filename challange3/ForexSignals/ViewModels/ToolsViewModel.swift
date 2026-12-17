import Foundation
import SwiftUI

struct PairSpec: Identifiable, Hashable {
    let id: String
    let pipSize: Double
    let pipValuePerStandardLotUSD: Double

    static let presets: [PairSpec] = [
        PairSpec(id: "EURUSD", pipSize: 0.0001, pipValuePerStandardLotUSD: 10.0),
        PairSpec(id: "GBPUSD", pipSize: 0.0001, pipValuePerStandardLotUSD: 10.0),
        PairSpec(id: "CADJPY", pipSize: 0.01, pipValuePerStandardLotUSD: 6.54),
        PairSpec(id: "USDJPY", pipSize: 0.01, pipValuePerStandardLotUSD: 6.54),
        PairSpec(id: "CADCHF", pipSize: 0.0001, pipValuePerStandardLotUSD: 11.24),
        PairSpec(id: "EURCHF", pipSize: 0.0001, pipValuePerStandardLotUSD: 11.24),
        PairSpec(id: "XAUUSD", pipSize: 0.1, pipValuePerStandardLotUSD: 10.0)
    ]
}

@Observable
final class ToolsViewModel {
    let tools: [ToolItem] = MockDataService.tools

    // Pip Calculator State
    var pipSelectedPair: PairSpec = PairSpec.presets[0]
    var pipLotSizeText: String = "1.00"
    var pipCountText: String = "25"

    var pipValuePerPip: Double {
        let lots = max(0, Double(pipLotSizeText) ?? 0)
        return lots * pipSelectedPair.pipValuePerStandardLotUSD
    }

    var totalPipValue: Double {
        let pips = max(0, Double(pipCountText) ?? 0)
        return pipValuePerPip * pips
    }

    // Lot Calculator State
    var lotAccountBalanceText: String = "10000"
    var lotRiskPercentText: String = "2.0"
    var lotStopLossPipsText: String = "30"
    var lotSelectedPair: PairSpec = PairSpec.presets[0]

    var lotRiskAmount: Double {
        let balance = max(0, Double(lotAccountBalanceText) ?? 0)
        let riskPct = max(0, Double(lotRiskPercentText) ?? 0)
        return balance * (riskPct / 100.0)
    }

    var recommendedStandardLots: Double {
        let stopLoss = max(0.1, Double(lotStopLossPipsText) ?? 0)
        let denom = stopLoss * lotSelectedPair.pipValuePerStandardLotUSD
        guard denom > 0 else { return 0 }
        return lotRiskAmount / denom
    }

    // Risk Calculator State
    var riskAccountBalanceText: String = "10000"
    var riskEntryPriceText: String = "112.149"
    var riskStopLossPriceText: String = "111.550"
    var riskLotSizeText: String = "0.50"
    var riskSelectedPair: PairSpec = PairSpec.presets[2] // CADJPY

    var riskStopLossPips: Double {
        guard let entry = Double(riskEntryPriceText),
              let stop = Double(riskStopLossPriceText),
              riskSelectedPair.pipSize > 0 else {
            return 0
        }
        return abs(entry - stop) / riskSelectedPair.pipSize
    }

    var riskDollarAmount: Double {
        let lots = max(0, Double(riskLotSizeText) ?? 0)
        return riskStopLossPips * lots * riskSelectedPair.pipValuePerStandardLotUSD
    }

    var riskPercentageOfAccount: Double {
        let balance = Double(riskAccountBalanceText) ?? 0
        guard balance > 0 else { return 0 }
        return (riskDollarAmount / balance) * 100.0
    }

    // Trading Sessions State
    var showUTCTime: Bool = true
    let tradingSessions: [TradingSessionInfo] = MockDataService.tradingSessions

    // Currency Strength State
    var currencyStrengths: [CurrencyStrengthEntry] = MockDataService.currencyStrengths

    func refreshCurrencyStrength() {
        currencyStrengths = currencyStrengths.map { entry in
            let delta = Double.random(in: -0.25...0.25)
            let updatedScore = min(9.8, max(1.2, entry.score + delta))
            let updatedChange = entry.changePercent + (delta * 0.4)
            return CurrencyStrengthEntry(
                code: entry.code,
                name: entry.name,
                flag: entry.flag,
                score: updatedScore,
                changePercent: updatedChange
            )
        }.sorted { $0.score > $1.score }
    }
}
