import Foundation

protocol MarketDataService {
    func historicalCandles(
        for instrument: String,
        timeframe: CandleTimeframe,
        limit: Int
    ) -> [Candle]
}

struct DemonstrationMarketDataService: MarketDataService {
    func historicalCandles(
        for instrument: String = "EURUSD",
        timeframe: CandleTimeframe = .m15,
        limit: Int = 100
    ) -> [Candle] {
        let count = max(0, limit)
        guard count > 0 else { return [] }

        let now = Date()
        var previousClose = 1.0800
        var candles: [Candle] = []
        candles.reserveCapacity(count)

        for index in 0..<count {
            let change: Double
            if index < count - 15 {
                change = 0.0004
            } else if index < count - 1 {
                change = -0.00035
            } else {
                change = 0.006
            }

            let open = previousClose
            let close = max(0.0001, open + change)
            let candle = Candle(
                timestamp: now.addingTimeInterval(-Double(count - index) * timeframe.interval),
                instrument: instrument,
                timeframe: timeframe,
                open: open,
                high: max(open, close) + 0.00012,
                low: min(open, close) - 0.00012,
                close: close,
                volume: 850 + Double(index * 9),
                spreadPips: 0.8,
                isClosed: true,
                source: .demonstration
            )
            candles.append(candle)
            previousClose = close
        }

        if let latest = candles.indices.last {
            let adjustedTimestamp = now.addingTimeInterval(-min(30, timeframe.interval * 0.1))
            let candle = candles[latest]
            candles[latest] = Candle(
                timestamp: adjustedTimestamp,
                instrument: candle.instrument,
                timeframe: candle.timeframe,
                open: candle.open,
                high: candle.high,
                low: candle.low,
                close: candle.close,
                volume: candle.volume,
                spreadPips: candle.spreadPips,
                isClosed: candle.isClosed,
                source: candle.source
            )
        }
        return candles
    }
}
