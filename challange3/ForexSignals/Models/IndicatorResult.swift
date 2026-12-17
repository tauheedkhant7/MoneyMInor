import Foundation

struct IndicatorResult: Hashable {
    let ema20: [Double?]
    let ema50: [Double?]
    let rsi14: [Double?]
    let macdLine: [Double?]
    let macdSignal: [Double?]
    let atr14: [Double?]

    var latest: IndicatorSnapshot? {
        guard let ema20Value = ema20.last ?? nil,
              let ema50Value = ema50.last ?? nil,
              let rsiValue = rsi14.last ?? nil,
              rsi14.count > 1,
              let previousRSI = rsi14[rsi14.count - 2],
              let macdValue = macdLine.last ?? nil,
              let macdSignalValue = macdSignal.last ?? nil,
              let atrValue = atr14.last ?? nil else { return nil }

        return IndicatorSnapshot(
            ema20: ema20Value,
            ema50: ema50Value,
            rsi14: rsiValue,
            previousRSI14: previousRSI,
            macdLine: macdValue,
            macdSignal: macdSignalValue,
            atr14: atrValue
        )
    }
}

struct IndicatorSnapshot: Hashable {
    let ema20: Double
    let ema50: Double
    let rsi14: Double
    let previousRSI14: Double
    let macdLine: Double
    let macdSignal: Double
    let atr14: Double
}
