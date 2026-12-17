import Foundation
import SwiftUI

enum SignalsTab: String, CaseIterable, Identifiable {
    case active = "ACTIVE"
    case closed = "CLOSED"

    var id: String { rawValue }
}

@Observable
final class SignalsViewModel {
    var selectedTab: SignalsTab = .active
    var activeSignals: [ForexSignal] = MockDataService.activeSignals
    var closedSignals: [ForexSignal] = MockDataService.closedSignals
    private(set) var demonstrationCandles: [Candle]
    private(set) var currentAnalysis: SignalAnalysisResult

    private let marketDataService: any MarketDataService
    private let signalEngine: SignalEngine
    private let instrumentSpecification = InstrumentSpecification.demoForex
    private(set) var riskPercentage: Double

    init(
        marketDataService: any MarketDataService = DemonstrationMarketDataService(),
        signalEngine: SignalEngine = SignalEngine(),
        riskPercentage: Double = 1
    ) {
        let resolvedRiskPercentage = min(max(riskPercentage, 0.1), 5)
        self.riskPercentage = resolvedRiskPercentage
        self.marketDataService = marketDataService
        self.signalEngine = signalEngine
        let candles = marketDataService.historicalCandles(
            for: instrumentSpecification.instrument,
            timeframe: .m15,
            limit: 100
        )
        self.demonstrationCandles = candles
        self.currentAnalysis = signalEngine.analyze(
            candles: candles,
            specification: instrumentSpecification,
            parameters: RiskParameters(
                accountBalance: 10_000,
                riskPercent: resolvedRiskPercentage,
                stopLossATRMultiplier: 1.5,
                takeProfitRiskReward: 2
            )
        )
    }

    var todaySignalsCount: Int {
        let formatter = signalDateFormatter
        let today = Calendar.current.dateComponents([.day, .month], from: Date())
        return (activeSignals + closedSignals).filter { signal in
            guard signal.source == .live,
                  let date = formatter.date(from: signal.openedAt) else { return false }
            let components = Calendar.current.dateComponents([.day, .month], from: date)
            return components.day == today.day && components.month == today.month
        }.count
    }

    var weeklyWinRate: String {
        let weekStart = Calendar.current.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        let recentClosedSignals = closedSignals.filter { signal in
            guard signal.source == .live,
                  let closedAt = signal.closedAt,
                  let date = signalDateFormatter.date(from: closedAt),
                  date >= weekStart else { return false }
            return signal.livePL != nil
        }

        guard !recentClosedSignals.isEmpty else { return "--" }
        let wins = recentClosedSignals.filter { ($0.livePL ?? 0) > 0 }.count
        let percentage = Int((Double(wins) / Double(recentClosedSignals.count) * 100).rounded())
        return "\(percentage)%"
    }

    var openTradesCount: String {
        let liveCount = activeSignals.filter { $0.source == .live }.count
        return liveCount == 0 ? "—" : "\(liveCount)"
    }

    var displayedSignals: [ForexSignal] {
        switch selectedTab {
        case .active: return activeSignals
        case .closed: return closedSignals
        }
    }

    func updateRiskPercentage(_ percentage: Double) {
        riskPercentage = min(max(percentage, 0.1), 5)
        refreshDemonstrationAnalysis()
    }

    func refreshDemonstrationAnalysis() {
        let candles = marketDataService.historicalCandles(
            for: instrumentSpecification.instrument,
            timeframe: .m15,
            limit: 100
        )
        demonstrationCandles = candles
        currentAnalysis = signalEngine.analyze(
            candles: candles,
            specification: instrumentSpecification,
            parameters: riskParameters
        )
    }

    private var riskParameters: RiskParameters {
        RiskParameters(accountBalance: 10_000, riskPercent: riskPercentage, stopLossATRMultiplier: 1.5, takeProfitRiskReward: 2)
    }

    private var signalDateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "d MMM, hh:mm a"
        formatter.defaultDate = Date()
        return formatter
    }
}
