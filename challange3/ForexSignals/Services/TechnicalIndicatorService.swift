import Foundation

struct TechnicalIndicatorService {
    func calculate(candles: [Candle]) -> IndicatorResult? {
        guard candles.count >= 60,
              candles.allSatisfy(\.isValidOHLC) else { return nil }

        let closes = candles.map(\.close)
        let ema20 = exponentialMovingAverage(closes, period: 20)
        let ema50 = exponentialMovingAverage(closes, period: 50)
        let rsi14 = relativeStrengthIndex(closes, period: 14)
        let (macdLine, macdSignal) = macd(closes, fast: 12, slow: 26, signal: 9)
        let atr14 = averageTrueRange(candles, period: 14)

        let result = IndicatorResult(
            ema20: ema20,
            ema50: ema50,
            rsi14: rsi14,
            macdLine: macdLine,
            macdSignal: macdSignal,
            atr14: atr14
        )
        return result.latest == nil ? nil : result
    }

    func exponentialMovingAverage(_ values: [Double], period: Int) -> [Double?] {
        guard period > 0 else { return Array(repeating: nil, count: values.count) }
        var result = Array<Double?>(repeating: nil, count: values.count)
        guard values.count >= period else { return result }

        let seedIndex = period - 1
        var current = values.prefix(period).reduce(0, +) / Double(period)
        result[seedIndex] = current
        let multiplier = 2.0 / (Double(period) + 1)

        for index in period..<values.count {
            current = (values[index] - current) * multiplier + current
            result[index] = current
        }
        return result
    }

    func relativeStrengthIndex(_ closes: [Double], period: Int = 14) -> [Double?] {
        var result = Array<Double?>(repeating: nil, count: closes.count)
        guard period > 0, closes.count > period else { return result }

        var averageGain = 0.0
        var averageLoss = 0.0
        for index in 1...period {
            let change = closes[index] - closes[index - 1]
            averageGain += max(change, 0)
            averageLoss += max(-change, 0)
        }
        averageGain /= Double(period)
        averageLoss /= Double(period)
        result[period] = rsi(averageGain: averageGain, averageLoss: averageLoss)

        if closes.count > period + 1 {
            for index in (period + 1)..<closes.count {
                let change = closes[index] - closes[index - 1]
                averageGain = (averageGain * Double(period - 1) + max(change, 0)) / Double(period)
                averageLoss = (averageLoss * Double(period - 1) + max(-change, 0)) / Double(period)
                result[index] = rsi(averageGain: averageGain, averageLoss: averageLoss)
            }
        }
        return result
    }

    func macd(
        _ closes: [Double],
        fast: Int = 12,
        slow: Int = 26,
        signal: Int = 9
    ) -> (line: [Double?], signal: [Double?]) {
        let fastEMA = exponentialMovingAverage(closes, period: fast)
        let slowEMA = exponentialMovingAverage(closes, period: slow)
        var line = Array<Double?>(repeating: nil, count: closes.count)

        for index in closes.indices {
            if let fastValue = fastEMA[index], let slowValue = slowEMA[index] {
                line[index] = fastValue - slowValue
            }
        }

        guard let firstIndex = line.firstIndex(where: { $0 != nil }) else {
            return (line, Array(repeating: nil, count: closes.count))
        }
        let compactLine = line[firstIndex...].compactMap { $0 }
        let compactSignal = exponentialMovingAverage(compactLine, period: signal)
        var alignedSignal = Array<Double?>(repeating: nil, count: closes.count)
        for offset in compactSignal.indices {
            alignedSignal[firstIndex + offset] = compactSignal[offset]
        }
        return (line, alignedSignal)
    }

    func averageTrueRange(_ candles: [Candle], period: Int = 14) -> [Double?] {
        var result = Array<Double?>(repeating: nil, count: candles.count)
        guard period > 0, candles.count > period else { return result }

        var trueRanges: [Double] = []
        trueRanges.reserveCapacity(candles.count - 1)
        for index in 1..<candles.count {
            let candle = candles[index]
            let previousClose = candles[index - 1].close
            trueRanges.append(
                max(
                    candle.high - candle.low,
                    max(abs(candle.high - previousClose), abs(candle.low - previousClose))
                )
            )
        }

        guard trueRanges.count >= period else { return result }
        var current = trueRanges.prefix(period).reduce(0, +) / Double(period)
        result[period] = current
        if trueRanges.count > period {
            for rangeIndex in period..<trueRanges.count {
                current = (current * Double(period - 1) + trueRanges[rangeIndex]) / Double(period)
                result[rangeIndex + 1] = current
            }
        }
        return result
    }

    private func rsi(averageGain: Double, averageLoss: Double) -> Double {
        if averageGain == 0 && averageLoss == 0 { return 50 }
        if averageLoss == 0 { return 100 }
        let relativeStrength = averageGain / averageLoss
        return 100 - 100 / (1 + relativeStrength)
    }
}
