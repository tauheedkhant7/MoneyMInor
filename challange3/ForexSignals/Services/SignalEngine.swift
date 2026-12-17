import Foundation

struct SignalEngine {
    let indicators: TechnicalIndicatorService
    let riskManagement: RiskManagementService

    init(
        indicators: TechnicalIndicatorService = TechnicalIndicatorService(),
        riskManagement: RiskManagementService = RiskManagementService()
    ) {
        self.indicators = indicators
        self.riskManagement = riskManagement
    }

    func analyze(
        candles: [Candle],
        specification: InstrumentSpecification?,
        parameters: RiskParameters = .standard,
        evaluationTime: Date = Date()
    ) -> SignalAnalysisResult {
        guard let latest = candles.last else {
            return hold(
                instrument: "—",
                timeframe: .m15,
                source: .demonstration,
                at: evaluationTime,
                reason: "No market candles are available."
            )
        }

        guard candles.count >= 60 else {
            return hold(
                instrument: latest.instrument,
                timeframe: latest.timeframe,
                source: latest.source,
                at: latest.timestamp,
                reason: "At least 60 closed candles are required to calculate all indicators."
            )
        }

        guard candles.allSatisfy({ $0.isValidOHLC
            && $0.instrument == latest.instrument
            && $0.timeframe == latest.timeframe
            && $0.source == latest.source
        }), zip(candles, candles.dropFirst()).allSatisfy({ $0.0.timestamp < $0.1.timestamp }) else {
            return hold(
                instrument: latest.instrument,
                timeframe: latest.timeframe,
                source: latest.source,
                at: latest.timestamp,
                reason: "Market data is invalid, mixed, or out of timestamp order."
            )
        }

        let age = evaluationTime.timeIntervalSince(latest.timestamp)
        let staleLimit = latest.timeframe.interval * 3
        let isStale = age > staleLimit || age < -5
        guard !isStale else {
            return hold(
                instrument: latest.instrument,
                timeframe: latest.timeframe,
                source: latest.source,
                at: latest.timestamp,
                reason: "The latest candle is stale. No signal was generated.",
                isStale: true
            )
        }

        guard latest.isClosed else {
            return hold(
                instrument: latest.instrument,
                timeframe: latest.timeframe,
                source: latest.source,
                at: latest.timestamp,
                reason: "The latest candle has not closed. Signals use closed candles only."
            )
        }

        guard let specification,
              specification.instrument == latest.instrument,
              let indicatorResult = indicators.calculate(candles: candles),
              let snapshot = indicatorResult.latest else {
            return hold(
                instrument: latest.instrument,
                timeframe: latest.timeframe,
                source: latest.source,
                at: latest.timestamp,
                reason: "Indicator history or instrument risk specifications are insufficient."
            )
        }

        guard snapshot.atr14.isFinite, snapshot.atr14 > 0 else {
            return hold(
                instrument: latest.instrument,
                timeframe: latest.timeframe,
                source: latest.source,
                at: latest.timestamp,
                reason: "ATR volatility could not establish a valid stop distance.",
                indicators: snapshot
            )
        }

        guard riskManagement.spreadPasses(
            spreadPips: latest.spreadPips,
            specification: specification
        ) else {
            return hold(
                instrument: latest.instrument,
                timeframe: latest.timeframe,
                source: latest.source,
                at: latest.timestamp,
                reason: "The current spread exceeds the configured instrument limit.",
                indicators: snapshot
            )
        }

        let trend: TrendBias
        let trendDifference = snapshot.ema20 - snapshot.ema50
        let neutralBand = max(latest.close * 0.000001, specification.pipSize * 0.05)
        if trendDifference > neutralBand {
            trend = .bullish
        } else if trendDifference < -neutralBand {
            trend = .bearish
        } else {
            trend = .neutral
        }

        let rsiCrossedAbove = snapshot.previousRSI14 <= 50 && snapshot.rsi14 > 50
        let rsiCrossedBelow = snapshot.previousRSI14 >= 50 && snapshot.rsi14 < 50
        let macdBullish = snapshot.macdLine > snapshot.macdSignal
        let macdBearish = snapshot.macdLine < snapshot.macdSignal

        let buyConfirmations = (trend == .bullish ? 1 : 0)
            + (rsiCrossedAbove ? 1 : 0)
            + (macdBullish ? 1 : 0)
        let sellConfirmations = (trend == .bearish ? 1 : 0)
            + (rsiCrossedBelow ? 1 : 0)
            + (macdBearish ? 1 : 0)

        let action: TechnicalSignalAction
        let confirmations: Int
        let details: [String]
        if trend == .bullish && buyConfirmations >= 2 {
            action = .buy
            confirmations = buyConfirmations
            details = [
                "EMA 20 is above EMA 50 (bullish trend).",
                rsiCrossedAbove
                    ? String(format: "RSI 14 crossed above 50 (%.1f).", snapshot.rsi14)
                    : String(format: "RSI 14 did not cross above 50 (%.1f).", snapshot.rsi14),
                macdBullish ? "MACD line is above its signal line." : "MACD is not bullish."
            ]
        } else if trend == .bearish && sellConfirmations >= 2 {
            action = .sell
            confirmations = sellConfirmations
            details = [
                "EMA 20 is below EMA 50 (bearish trend).",
                rsiCrossedBelow
                    ? String(format: "RSI 14 crossed below 50 (%.1f).", snapshot.rsi14)
                    : String(format: "RSI 14 did not cross below 50 (%.1f).", snapshot.rsi14),
                macdBearish ? "MACD line is below its signal line." : "MACD is not bearish."
            ]
        } else {
            let selectedConfirmations: Int
            if trend == .bullish {
                selectedConfirmations = buyConfirmations
            } else if trend == .bearish {
                selectedConfirmations = sellConfirmations
            } else {
                selectedConfirmations = max(buyConfirmations, sellConfirmations)
            }
            let reasons: [String]
            if trend == .neutral {
                reasons = ["EMA 20 and EMA 50 do not establish a clear trend."]
            } else if trend == .bullish {
                reasons = ["Bullish EMA trend is present, but fewer than two BUY confirmations agree."]
            } else {
                reasons = ["Bearish EMA trend is present, but fewer than two SELL confirmations agree."]
            }
            return hold(
                instrument: latest.instrument,
                timeframe: latest.timeframe,
                source: latest.source,
                at: latest.timestamp,
                reason: reasons[0],
                confirmations: selectedConfirmations,
                indicators: snapshot,
                trend: trend,
                details: [
                    "EMA trend: \(trend.rawValue).",
                    trend == .neutral
                        ? String(format: "RSI 14 is %.1f; EMA trend is unclear.", snapshot.rsi14)
                        : String(format: "RSI 14 is %.1f; required 50-line cross is %@.", snapshot.rsi14, (trend == .bullish ? rsiCrossedAbove : rsiCrossedBelow) ? "present" : "absent"),
                    "MACD: \(macdBullish ? "bullish" : macdBearish ? "bearish" : "neutral")."
                ],
                confirmationStates: [
                    trend == .neutral ? nil : true,
                    trend == .neutral ? nil : (trend == .bullish ? rsiCrossedAbove : rsiCrossedBelow),
                    trend == .neutral ? nil : (trend == .bullish ? macdBullish : macdBearish)
                ]
            )
        }

        guard let levels = riskManagement.priceLevels(
            action: action,
            entry: latest.close,
            atr: snapshot.atr14,
            specification: specification,
            parameters: parameters
        ), let sizing = riskManagement.positionSize(
            accountBalance: parameters.accountBalance,
            riskPercent: parameters.riskPercent,
            entry: latest.close,
            stopLoss: levels.stopLoss,
            specification: specification
        ) else {
            return hold(
                instrument: latest.instrument,
                timeframe: latest.timeframe,
                source: latest.source,
                at: latest.timestamp,
                reason: "Configured risk limits cannot establish a valid position size.",
                confirmations: confirmations,
                indicators: snapshot,
                trend: trend,
                details: details,
                confirmationStates: action == .buy
                    ? [true, rsiCrossedAbove, macdBullish]
                    : [true, rsiCrossedBelow, macdBearish]
            )
        }

        return SignalAnalysisResult(
            instrument: latest.instrument,
            timeframe: latest.timeframe,
            action: action,
            trend: trend,
            confirmations: confirmations,
            confirmationDetails: details,
            confirmationStates: action == .buy
                ? [true, rsiCrossedAbove, macdBullish]
                : [true, rsiCrossedBelow, macdBearish],
            rejectionReasons: [],
            indicators: snapshot,
            entryPrice: latest.close,
            stopLoss: levels.stopLoss,
            takeProfit: levels.takeProfit,
            riskRewardRatio: levels.riskRewardRatio,
            estimatedPositionLots: sizing.lots,
            estimatedRiskAmount: sizing.estimatedRiskAmount,
            evaluatedAt: latest.timestamp,
            dataSource: latest.source,
            isStale: false
        )
    }

    private func hold(
        instrument: String,
        timeframe: CandleTimeframe,
        source: MarketDataSource,
        at date: Date,
        reason: String,
        confirmations: Int = 0,
        indicators: IndicatorSnapshot? = nil,
        trend: TrendBias = .neutral,
        details: [String] = [],
        confirmationStates: [Bool?] = [],
        isStale: Bool = false
    ) -> SignalAnalysisResult {
        SignalAnalysisResult(
            instrument: instrument,
            timeframe: timeframe,
            action: .hold,
            trend: trend,
            confirmations: confirmations,
            confirmationDetails: details,
            confirmationStates: confirmationStates,
            rejectionReasons: [reason],
            indicators: indicators,
            entryPrice: nil,
            stopLoss: nil,
            takeProfit: nil,
            riskRewardRatio: nil,
            estimatedPositionLots: nil,
            estimatedRiskAmount: nil,
            evaluatedAt: date,
            dataSource: source,
            isStale: isStale
        )
    }
}
