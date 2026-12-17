import Foundation

struct BacktestAssumptions: Hashable {
    var trainingFraction: Double = 0.7
    var initialBalance: Double = 10_000
    var riskPercent: Double = 1
    var spreadPips: Double = 0.8
    var slippagePips: Double = 0.2
}

struct BacktestTrade: Identifiable, Hashable {
    let id: Int
    let action: TechnicalSignalAction
    let entryTime: Date
    let exitTime: Date
    let entryPrice: Double
    let exitPrice: Double
    let grossRiskReward: Double
    let tradingCost: Double
    let netProfitLoss: Double
}

struct BacktestReport: Hashable {
    let trainingCandleCount: Int
    let testingCandleCount: Int
    let trades: [BacktestTrade]
    let winningTrades: Int
    let losingTrades: Int
    let winRate: Double
    let profitFactor: Double?
    let maximumDrawdownPercent: Double
    let averageRiskReward: Double
    let totalTradingCosts: Double
    let assumptions: BacktestAssumptions

    var totalTrades: Int { trades.count }
}

struct BacktestingService {
    let engine: SignalEngine
    let riskManagement: RiskManagementService

    init(
        engine: SignalEngine = SignalEngine(),
        riskManagement: RiskManagementService = RiskManagementService()
    ) {
        self.engine = engine
        self.riskManagement = riskManagement
    }

    /// Signals use only the prefix through candle close; fills begin at the next candle open.
    func runWalkForward(
        candles: [Candle],
        specification: InstrumentSpecification,
        assumptions: BacktestAssumptions = BacktestAssumptions()
    ) -> BacktestReport {
        let safeFraction = min(max(assumptions.trainingFraction, 0.1), 0.9)
        let testStart = Int((Double(candles.count) * safeFraction).rounded(.down))
        var trades: [BacktestTrade] = []
        var equity = assumptions.initialBalance
        var peakEquity = equity
        var maximumDrawdown = 0.0
        var totalCosts = 0.0
        var currentIndex = max(testStart, 60)

        while currentIndex < candles.count - 1 {
            let history = Array(candles[0...currentIndex])
            let signalCandle = candles[currentIndex]
            let riskParameters = RiskParameters(
                accountBalance: equity,
                riskPercent: assumptions.riskPercent,
                stopLossATRMultiplier: RiskParameters.standard.stopLossATRMultiplier,
                takeProfitRiskReward: RiskParameters.standard.takeProfitRiskReward
            )
            let analysis = engine.analyze(
                candles: history,
                specification: specification,
                parameters: riskParameters,
                evaluationTime: signalCandle.timestamp
            )
            guard analysis.action != .hold,
                  let atr = analysis.indicators?.atr14 else {
                currentIndex += 1
                continue
            }

            let entryIndex = currentIndex + 1
            let entryCandle = candles[entryIndex]
            let entryPrice = entryCandle.open
            guard let levels = riskManagement.priceLevels(
                action: analysis.action,
                entry: entryPrice,
                atr: atr,
                specification: specification,
                parameters: riskParameters
            ), let sizing = riskManagement.positionSize(
                accountBalance: equity,
                riskPercent: assumptions.riskPercent,
                entry: entryPrice,
                stopLoss: levels.stopLoss,
                specification: specification
            ) else {
                currentIndex += 1
                continue
            }

            var exitIndex = entryIndex
            var exitPrice = entryCandle.close
            var exited = false
            while exitIndex < candles.count {
                let candle = candles[exitIndex]
                if analysis.action == .buy {
                    if candle.low <= levels.stopLoss {
                        exitPrice = levels.stopLoss
                        exited = true
                    } else if candle.high >= levels.takeProfit {
                        exitPrice = levels.takeProfit
                        exited = true
                    }
                } else {
                    if candle.high >= levels.stopLoss {
                        exitPrice = levels.stopLoss
                        exited = true
                    } else if candle.low <= levels.takeProfit {
                        exitPrice = levels.takeProfit
                        exited = true
                    }
                }
                if exited { break }
                if exitIndex + 1 < candles.count {
                    exitIndex += 1
                } else {
                    exitPrice = candle.close
                    break
                }
            }

            let directionMultiplier = analysis.action == .buy ? 1.0 : -1.0
            let grossRiskReward = ((exitPrice - entryPrice) * directionMultiplier) / levels.stopDistance
            let totalCostPips = max(0, assumptions.spreadPips) + max(0, assumptions.slippagePips)
            let tradingCost = totalCostPips * specification.pipValuePerStandardLot * sizing.lots
            let netProfitLoss = grossRiskReward * sizing.estimatedRiskAmount - tradingCost

            trades.append(
                BacktestTrade(
                    id: trades.count,
                    action: analysis.action,
                    entryTime: entryCandle.timestamp,
                    exitTime: candles[exitIndex].timestamp,
                    entryPrice: entryPrice,
                    exitPrice: exitPrice,
                    grossRiskReward: grossRiskReward,
                    tradingCost: tradingCost,
                    netProfitLoss: netProfitLoss
                )
            )
            equity += netProfitLoss
            totalCosts += tradingCost
            peakEquity = max(peakEquity, equity)
            if peakEquity > 0 {
                maximumDrawdown = max(maximumDrawdown, (peakEquity - equity) / peakEquity * 100)
            }
            currentIndex = max(exitIndex + 1, currentIndex + 1)
        }

        let wins = trades.filter { $0.netProfitLoss > 0 }
        let losses = trades.filter { $0.netProfitLoss < 0 }
        let grossWins = wins.reduce(0) { $0 + $1.netProfitLoss }
        let grossLosses = abs(losses.reduce(0) { $0 + $1.netProfitLoss })
        let winRate = trades.isEmpty ? 0 : Double(wins.count) / Double(trades.count) * 100
        let factor = grossLosses > 0 ? grossWins / grossLosses : nil
        let averageReward = trades.isEmpty ? 0 : trades.reduce(0) { $0 + $1.grossRiskReward } / Double(trades.count)

        return BacktestReport(
            trainingCandleCount: min(testStart, candles.count),
            testingCandleCount: max(0, candles.count - testStart),
            trades: trades,
            winningTrades: wins.count,
            losingTrades: losses.count,
            winRate: winRate,
            profitFactor: factor,
            maximumDrawdownPercent: maximumDrawdown,
            averageRiskReward: averageReward,
            totalTradingCosts: totalCosts,
            assumptions: assumptions
        )
    }
}
