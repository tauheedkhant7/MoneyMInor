import Foundation

struct RiskPriceLevels: Hashable {
    let stopLoss: Double
    let takeProfit: Double
    let riskRewardRatio: Double
    let stopDistance: Double
}

struct RiskManagementService {
    func priceLevels(
        action: TechnicalSignalAction,
        entry: Double,
        atr: Double,
        specification: InstrumentSpecification,
        parameters: RiskParameters
    ) -> RiskPriceLevels? {
        guard action != .hold,
              entry.isFinite, entry > 0,
              atr.isFinite, atr > 0,
              parameters.stopLossATRMultiplier > 0,
              parameters.takeProfitRiskReward > 0,
              specification.pipSize > 0 else { return nil }

        let stopDistance = atr * parameters.stopLossATRMultiplier
        let targetDistance = stopDistance * parameters.takeProfitRiskReward
        switch action {
        case .buy:
            return RiskPriceLevels(
                stopLoss: entry - stopDistance,
                takeProfit: entry + targetDistance,
                riskRewardRatio: parameters.takeProfitRiskReward,
                stopDistance: stopDistance
            )
        case .sell:
            return RiskPriceLevels(
                stopLoss: entry + stopDistance,
                takeProfit: entry - targetDistance,
                riskRewardRatio: parameters.takeProfitRiskReward,
                stopDistance: stopDistance
            )
        case .hold:
            return nil
        }
    }

    func positionSize(
        accountBalance: Double,
        riskPercent: Double,
        entry: Double,
        stopLoss: Double,
        specification: InstrumentSpecification
    ) -> PositionSizingResult? {
        guard accountBalance.isFinite, accountBalance > 0,
              riskPercent.isFinite, riskPercent > 0, riskPercent <= 100,
              entry.isFinite, stopLoss.isFinite,
              specification.pipSize > 0,
              specification.pipValuePerStandardLot > 0,
              specification.minimumLot > 0,
              specification.lotStep > 0 else { return nil }

        let stopDistancePips = abs(entry - stopLoss) / specification.pipSize
        guard stopDistancePips > 0 else { return nil }

        let riskAmount = accountBalance * riskPercent / 100
        let riskPerLot = stopDistancePips * specification.pipValuePerStandardLot
        let rawLots = riskAmount / riskPerLot
        let steppedLots = floor(rawLots / specification.lotStep + 1e-9) * specification.lotStep
        guard steppedLots >= specification.minimumLot else { return nil }

        return PositionSizingResult(
            lots: steppedLots,
            estimatedRiskAmount: steppedLots * riskPerLot,
            stopDistancePips: stopDistancePips,
            notionalExposure: steppedLots * specification.contractSize * entry
        )
    }

    func spreadPasses(
        spreadPips: Double?,
        specification: InstrumentSpecification
    ) -> Bool {
        guard let spreadPips else { return true }
        return spreadPips.isFinite
            && spreadPips >= 0
            && spreadPips <= specification.maximumSpreadPips
    }
}
