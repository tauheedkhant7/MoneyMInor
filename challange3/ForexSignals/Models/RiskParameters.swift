import Foundation

struct RiskParameters: Hashable {
    var accountBalance: Double
    var riskPercent: Double
    var stopLossATRMultiplier: Double
    var takeProfitRiskReward: Double

    static let standard = RiskParameters(
        accountBalance: 10_000,
        riskPercent: 1,
        stopLossATRMultiplier: 1.5,
        takeProfitRiskReward: 2
    )
}

struct InstrumentSpecification: Hashable {
    let instrument: String
    let pipSize: Double
    let contractSize: Double
    let pipValuePerStandardLot: Double
    let minimumLot: Double
    let lotStep: Double
    let maximumSpreadPips: Double

    static let demoForex = InstrumentSpecification(
        instrument: "EURUSD",
        pipSize: 0.0001,
        contractSize: 100_000,
        pipValuePerStandardLot: 10,
        minimumLot: 0.01,
        lotStep: 0.01,
        maximumSpreadPips: 2
    )

    static let demoGold = InstrumentSpecification(
        instrument: "XAUUSD",
        pipSize: 0.1,
        contractSize: 100,
        pipValuePerStandardLot: 10,
        minimumLot: 0.01,
        lotStep: 0.01,
        maximumSpreadPips: 5
    )
}

struct PositionSizingResult: Hashable {
    let lots: Double
    let estimatedRiskAmount: Double
    let stopDistancePips: Double
    let notionalExposure: Double
}
