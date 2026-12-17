import Foundation
import SwiftUI

enum EventImpact: String, Codable, CaseIterable {
    case low = "LOW"
    case medium = "MEDIUM"
    case high = "HIGH"

    var color: Color {
        switch self {
        case .low: return AppColors.primaryGreen
        case .medium: return AppColors.warningOrange
        case .high: return AppColors.sellRed
        }
    }

    var backgroundColor: Color {
        switch self {
        case .low: return AppColors.darkGreen
        case .medium: return AppColors.darkOrange
        case .high: return AppColors.darkRed
        }
    }
}

enum CalendarDateRange: String, CaseIterable, Identifiable {
    case today = "Today"
    case thisWeek = "This Week"
    case upcoming = "Dec 14 – Dec 16"

    var id: String { rawValue }
}

struct EconomicEvent: Identifiable, Hashable {
    let id: UUID
    let title: String
    let countryName: String
    let countryFlag: String
    let currencyCode: String
    let impact: EventImpact
    let dateSection: String
    let time: String
    let actual: String?
    let forecast: String?
    let previous: String?
    let rangeTag: CalendarDateRange

    init(
        id: UUID = UUID(),
        title: String,
        countryName: String,
        countryFlag: String,
        currencyCode: String,
        impact: EventImpact,
        dateSection: String,
        time: String,
        actual: String? = nil,
        forecast: String? = nil,
        previous: String? = nil,
        rangeTag: CalendarDateRange = .today
    ) {
        self.id = id
        self.title = title
        self.countryName = countryName
        self.countryFlag = countryFlag
        self.currencyCode = currencyCode
        self.impact = impact
        self.dateSection = dateSection
        self.time = time
        self.actual = actual
        self.forecast = forecast
        self.previous = previous
        self.rangeTag = rangeTag
    }
}

struct NewsItem: Identifiable, Hashable {
    let id: UUID
    let headline: String
    let summary: String
    let publishedAt: String
    let category: String
    let source: String

    init(
        id: UUID = UUID(),
        headline: String,
        summary: String,
        publishedAt: String,
        category: String = "Markets",
        source: String = "Forex Wire"
    ) {
        self.id = id
        self.headline = headline
        self.summary = summary
        self.publishedAt = publishedAt
        self.category = category
        self.source = source
    }
}
