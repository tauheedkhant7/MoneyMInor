import Foundation
import SwiftUI
import Testing
@testable import ForexSignals

struct ForexSignalsTests {
    private let indicators = TechnicalIndicatorService()

    @Test func exponentialMovingAverageStartsWithPeriodSimpleAverage() {
        let values = indicators.exponentialMovingAverage([1, 2, 3], period: 2)
        #expect(values[0] == nil)
        #expect(values[1] == 1.5)
        #expect(values[2] == 2.5)
    }

    @Test func rsiReturnsOneHundredForUninterruptedGains() {
        let closes = (0...15).map { 1.0 + Double($0) * 0.001 }
        let values = indicators.relativeStrengthIndex(closes, period: 14)
        #expect(values[13] == nil)
        #expect(values[14] == 100)
        #expect(values[15] == 100)
    }

    @Test func averageTrueRangeUsesTrueRangeAndReturnsPeriodAverage() {
        let start = Date()
        let candles = [
            makeCandle(time: start, open: 10, high: 11, low: 9, close: 10),
            makeCandle(time: start.addingTimeInterval(900), open: 10, high: 12, low: 9, close: 11),
            makeCandle(time: start.addingTimeInterval(1_800), open: 11, high: 13, low: 10, close: 12)
        ]
        let values = indicators.averageTrueRange(candles, period: 2)
        #expect(values[1] == nil)
        #expect(values[2] == 3)
    }

    @Test func macdSignalWaitsForNineMacdObservations() {
        let closes = (0..<33).map { 1.0 + Double($0) * 0.001 }
        let result = indicators.macd(closes)
        #expect(result.line[32] != nil)
        #expect(result.signal[32] == nil)
    }

    @Test func engineGeneratesExplainableDemoBuyFromClosedCandles() {
        let candles = DemonstrationMarketDataService().historicalCandles(
            for: "EURUSD",
            timeframe: .m15,
            limit: 100
        )
        let analysis = SignalEngine().analyze(
            candles: candles,
            specification: .demoForex,
            evaluationTime: candles[candles.count - 1].timestamp
        )

        #expect(analysis.action == .buy)
        #expect(analysis.confirmations >= 2)
        #expect(analysis.confirmations <= 3)
        #expect(analysis.entryPrice != nil)
        #expect(analysis.stopLoss != nil)
        #expect(analysis.takeProfit != nil)
        #expect(analysis.dataSource == .demonstration)
        #expect(analysis.confirmationDetails.count == 3)
    }

    @Test func engineGeneratesSellWhenBearishConfirmationsAlign() {
        let bullish = DemonstrationMarketDataService().historicalCandles(
            for: "EURUSD",
            timeframe: .m15,
            limit: 100
        )
        let mirrored = bullish.map { candle in
            Candle(
                timestamp: candle.timestamp,
                instrument: candle.instrument,
                timeframe: candle.timeframe,
                open: 2.16 - candle.open,
                high: 2.16 - candle.low,
                low: 2.16 - candle.high,
                close: 2.16 - candle.close,
                volume: candle.volume,
                spreadPips: candle.spreadPips,
                isClosed: candle.isClosed,
                source: candle.source
            )
        }
        let analysis = SignalEngine().analyze(
            candles: mirrored,
            specification: .demoForex,
            evaluationTime: mirrored[mirrored.count - 1].timestamp
        )

        #expect(analysis.action == .sell)
        #expect(analysis.confirmations >= 2)
        #expect(analysis.stopLoss != nil)
        #expect(analysis.takeProfit != nil)
    }

    @Test func engineHoldsWhenSpreadExceedsConfiguredLimit() {
        let candles = DemonstrationMarketDataService().historicalCandles(
            for: "EURUSD",
            timeframe: .m15,
            limit: 100
        )
        let latest = candles[candles.count - 1]
        let wideSpread = Candle(
            timestamp: latest.timestamp,
            instrument: latest.instrument,
            timeframe: latest.timeframe,
            open: latest.open,
            high: latest.high,
            low: latest.low,
            close: latest.close,
            volume: latest.volume,
            spreadPips: 3,
            isClosed: true,
            source: latest.source
        )
        let analysis = SignalEngine().analyze(
            candles: Array(candles.dropLast()) + [wideSpread],
            specification: .demoForex,
            evaluationTime: latest.timestamp
        )

        #expect(analysis.action == .hold)
        #expect(analysis.rejectionReasons.first?.contains("spread") == true)
    }

    @Test func engineHoldsWhenHistoryIsInsufficient() {
        let candles = DemonstrationMarketDataService().historicalCandles(
            for: "EURUSD",
            timeframe: .m15,
            limit: 59
        )
        let analysis = SignalEngine().analyze(
            candles: candles,
            specification: .demoForex,
            evaluationTime: candles.last?.timestamp ?? Date()
        )

        #expect(analysis.action == .hold)
        #expect(analysis.rejectionReasons.first?.contains("60 closed candles") == true)
    }

    @Test func engineHoldsWhenLatestCandleIsUnclosedOrStale() {
        let service = DemonstrationMarketDataService()
        let candles = service.historicalCandles(for: "EURUSD", timeframe: .m15, limit: 100)
        let latest = candles[candles.count - 1]
        let unclosed = Candle(
            timestamp: latest.timestamp,
            instrument: latest.instrument,
            timeframe: latest.timeframe,
            open: latest.open,
            high: latest.high,
            low: latest.low,
            close: latest.close,
            volume: latest.volume,
            spreadPips: latest.spreadPips,
            isClosed: false,
            source: latest.source
        )
        let unclosedAnalysis = SignalEngine().analyze(
            candles: Array(candles.dropLast()) + [unclosed],
            specification: .demoForex,
            evaluationTime: latest.timestamp
        )
        let staleAnalysis = SignalEngine().analyze(
            candles: candles,
            specification: .demoForex,
            evaluationTime: latest.timestamp.addingTimeInterval(10_000)
        )

        #expect(unclosedAnalysis.action == .hold)
        #expect(unclosedAnalysis.rejectionReasons.first?.contains("has not closed") == true)
        #expect(staleAnalysis.action == .hold)
        #expect(staleAnalysis.isStale)
    }

    @Test func positionSizingUsesConfiguredPipValueAndRiskPercent() {
        let result = RiskManagementService().positionSize(
            accountBalance: 10_000,
            riskPercent: 1,
            entry: 1.1000,
            stopLoss: 1.0950,
            specification: .demoForex
        )

        #expect(abs((result?.lots ?? 0) - 0.2) < 0.000001)
        #expect(abs((result?.estimatedRiskAmount ?? 0) - 100) < 0.000001)
        #expect(abs((result?.stopDistancePips ?? 0) - 50) < 0.000001)
        #expect(abs((result?.notionalExposure ?? 0) - 22_000) < 0.1)
    }

    @Test func spreadFilterRejectsSpreadAboveInstrumentLimit() {
        let service = RiskManagementService()
        #expect(service.spreadPasses(spreadPips: 1.5, specification: .demoForex))
        #expect(!service.spreadPasses(spreadPips: 2.1, specification: .demoForex))
        #expect(service.spreadPasses(spreadPips: nil, specification: .demoForex))
    }

    @Test func walkForwardReportKeepsTrainingAndTestingPeriodsSeparate() {
        let candles = DemonstrationMarketDataService().historicalCandles(
            for: "EURUSD",
            timeframe: .m15,
            limit: 100
        )
        let report = BacktestingService().runWalkForward(
            candles: candles,
            specification: .demoForex
        )

        #expect(report.trainingCandleCount == 70)
        #expect(report.testingCandleCount == 30)
        #expect(report.assumptions.spreadPips == 0.8)
        #expect(report.assumptions.slippagePips == 0.2)
        #expect(report.winRate >= 0 && report.winRate <= 100)
        #expect(report.maximumDrawdownPercent >= 0)
    }

    private func makeCandle(
        time: Date,
        open: Double,
        high: Double,
        low: Double,
        close: Double
    ) -> Candle {
        Candle(
            timestamp: time,
            instrument: "EURUSD",
            timeframe: .m15,
            open: open,
            high: high,
            low: low,
            close: close,
            volume: 1,
            spreadPips: nil,
            isClosed: true,
            source: .demonstration
        )
    }

    @Test func demonstrationTradeExamplesDoNotClaimLivePerformance() {
        let viewModel = SignalsViewModel()
        #expect(viewModel.weeklyWinRate == "--")
        #expect(viewModel.openTradesCount == "—")
        #expect(viewModel.activeSignals.allSatisfy { $0.source == .demonstration })
    }

    @Test func appearancePreferenceMapsToSystemLightAndDark() {
        #expect(ThemeManager.preferredColorScheme(for: AppearancePreference.system.rawValue) == nil)
        #expect(ThemeManager.preferredColorScheme(for: AppearancePreference.light.rawValue) == .light)
        #expect(ThemeManager.preferredColorScheme(for: AppearancePreference.dark.rawValue) == .dark)
        #expect(ThemeManager.preferredColorScheme(for: "invalid") == .dark)
    }
}
