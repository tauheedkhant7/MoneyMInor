import Foundation
import SwiftUI

enum NewsCalendarSegment: String, CaseIterable, Identifiable {
    case calendar = "CALENDAR"
    case news = "NEWS"

    var id: String { rawValue }
}

@Observable
final class NewsCalendarViewModel {
    var selectedSegment: NewsCalendarSegment = .calendar
    var searchQuery: String = ""
    var selectedImpactFilter: EventImpact? = nil // nil means All
    var selectedDateRange: CalendarDateRange = .thisWeek
    var showFilterSheet: Bool = false

    let allEvents: [EconomicEvent] = MockDataService.economicEvents
    let allNews: [NewsItem] = MockDataService.newsItems

    var filteredEvents: [EconomicEvent] {
        allEvents.filter { event in
            let matchesRange: Bool = {
                switch selectedDateRange {
                case .today:
                    return event.rangeTag == .today
                case .thisWeek:
                    return event.rangeTag == .today || event.rangeTag == .thisWeek
                case .upcoming:
                    return true
                }
            }()

            let matchesImpact = selectedImpactFilter == nil || event.impact == selectedImpactFilter

            let query = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
            let matchesQuery = query.isEmpty
                || event.title.localizedCaseInsensitiveContains(query)
                || event.countryName.localizedCaseInsensitiveContains(query)
                || event.currencyCode.localizedCaseInsensitiveContains(query)

            return matchesRange && matchesImpact && matchesQuery
        }
    }

    var groupedEventSections: [(date: String, events: [EconomicEvent])] {
        var order: [String] = []
        var map: [String: [EconomicEvent]] = [:]

        for event in filteredEvents {
            if map[event.dateSection] == nil {
                order.append(event.dateSection)
                map[event.dateSection] = []
            }
            map[event.dateSection]?.append(event)
        }

        return order.compactMap { date in
            guard let items = map[date] else { return nil }
            return (date: date, events: items)
        }
    }

    var filteredNews: [NewsItem] {
        let query = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return allNews }
        return allNews.filter { item in
            item.headline.localizedCaseInsensitiveContains(query)
                || item.summary.localizedCaseInsensitiveContains(query)
                || item.category.localizedCaseInsensitiveContains(query)
        }
    }

    var activeFilterCount: Int {
        var count = 0
        if selectedImpactFilter != nil { count += 1 }
        if selectedDateRange != .thisWeek { count += 1 }
        return count
    }

    func resetFilters() {
        selectedImpactFilter = nil
        selectedDateRange = .thisWeek
        searchQuery = ""
    }
}
