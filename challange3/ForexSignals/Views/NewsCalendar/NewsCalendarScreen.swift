import SwiftUI

struct NewsCalendarScreen: View {
    @Bindable var appViewModel: AppViewModel
    @Bindable var viewModel: NewsCalendarViewModel

    var body: some View {
        NewsCalendarContentView(viewModel: viewModel, showSegmentedControl: true)
            .background(AppColors.mainBackground)
            .navigationTitle("News")
            .navigationBarTitleDisplayMode(.large)
            .searchable(text: $viewModel.searchQuery, prompt: "Search news or events")
            .toolbar {
                AppToolbarActions(appViewModel: appViewModel)
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        viewModel.showFilterSheet = true
                    } label: {
                        Image(systemName: "line.3.horizontal.decrease")
                    }
                    .accessibilityLabel("Filter calendar events")
                }
            }
            .sheet(isPresented: $viewModel.showFilterSheet) {
                CalendarFilterSheet(viewModel: viewModel)
            }
    }
}

struct NewsCalendarContentView: View {
    @Bindable var viewModel: NewsCalendarViewModel
    var showSegmentedControl: Bool = true

    var body: some View {
        VStack(spacing: 12) {
            if showSegmentedControl {
                Picker("News section", selection: $viewModel.selectedSegment) {
                    Text("Calendar").tag(NewsCalendarSegment.calendar)
                    Text("News").tag(NewsCalendarSegment.news)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, AppMetrics.screenPadding)
                .padding(.top, 4)
                .accessibilityLabel("News section")
            }

            // Date Range Selector (for Calendar)
            if viewModel.selectedSegment == .calendar || !showSegmentedControl {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(CalendarDateRange.allCases) { range in
                            let isSelected = viewModel.selectedDateRange == range
                            Button {
                                withAnimation(.easeInOut(duration: 0.18)) {
                                    viewModel.selectedDateRange = range
                                }
                            } label: {
                                HStack(spacing: 5) {
                                    Image(systemName: "calendar")
                                        .font(.system(size: 11, weight: .semibold))
                                    Text(range.rawValue)
                                        .font(.system(size: 12, weight: .semibold))
                                }
                                .foregroundStyle(isSelected ? AppColors.brightGold : AppColors.secondaryText)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 7)
                                .background(isSelected ? AppColors.darkGold : AppColors.cardBackground)
                                .clipShape(Capsule())
                                .overlay(
                                    Capsule()
                                        .stroke(
                                            isSelected ? AppColors.royalGold.opacity(0.85) : AppColors.borderColor,
                                            lineWidth: 1
                                        )
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, AppMetrics.screenPadding)
                }
            }

            // Content Area
            ScrollView(showsIndicators: false) {
                if viewModel.selectedSegment == .calendar || !showSegmentedControl {
                    calendarList
                } else {
                    newsList
                }
            }
        }
    }

    @ViewBuilder
    private var calendarList: some View {
        let sections = viewModel.groupedEventSections
        if sections.isEmpty {
            emptyState(
                icon: "calendar.badge.exclamationmark",
                title: "No Matching Events",
                subtitle: "Try adjusting your search or impact filter."
            )
        } else {
            LazyVStack(alignment: .leading, spacing: 16) {
                ForEach(sections, id: \.date) { section in
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text(section.date.uppercased())
                                .font(AppTypography.sectionTitle)
                                .tracking(0.6)
                                .foregroundStyle(AppColors.royalGold)

                            Spacer()

                            Text("\(section.events.count) events")
                                .font(.system(size: 11.5, weight: .medium))
                                .foregroundStyle(AppColors.secondaryText)
                        }
                        .padding(.top, 4)

                        ForEach(section.events) { event in
                            EconomicEventCard(event: event)
                        }
                    }
                }
            }
            .padding(.horizontal, AppMetrics.screenPadding)
            .padding(.bottom, 24)
        }
    }

    @ViewBuilder
    private var newsList: some View {
        let items = viewModel.filteredNews
        if items.isEmpty {
            emptyState(
                icon: "newspaper",
                title: "No Matching News",
                subtitle: "Try searching with another keyword."
            )
        } else {
            LazyVStack(spacing: AppMetrics.itemSpacing) {
                ForEach(items) { item in
                    NavigationLink {
                        NewsDetailScreen(item: item)
                    } label: {
                        NewsCard(item: item)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, AppMetrics.screenPadding)
            .padding(.top, 4)
            .padding(.bottom, 24)
        }
    }

    private func emptyState(icon: String, title: String, subtitle: String) -> some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 34))
                .foregroundStyle(AppColors.secondaryText)
            Text(title)
                .font(AppTypography.cardTitle)
                .foregroundStyle(AppColors.primaryText)
            Text(subtitle)
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.secondaryText)
            Button("Reset Filters") {
                viewModel.resetFilters()
            }
            .font(.system(size: 13, weight: .bold))
            .foregroundStyle(AppColors.primaryGreen)
            .padding(.top, 4)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 56)
    }
}

struct CalendarFilterSheet: View {
    @Bindable var viewModel: NewsCalendarViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("IMPACT LEVEL")
                        .font(AppTypography.sectionTitle)
                        .foregroundStyle(AppColors.secondaryText)

                    HStack(spacing: 8) {
                        impactChip(title: "All", impact: nil)
                        ForEach(EventImpact.allCases, id: \.self) { impact in
                            impactChip(title: impact.rawValue, impact: impact)
                        }
                    }
                }
                .fintechCard()

                VStack(alignment: .leading, spacing: 10) {
                    Text("DATE RANGE")
                        .font(AppTypography.sectionTitle)
                        .foregroundStyle(AppColors.secondaryText)

                    VStack(spacing: 8) {
                        ForEach(CalendarDateRange.allCases) { range in
                            let isSelected = viewModel.selectedDateRange == range
                            Button {
                                viewModel.selectedDateRange = range
                            } label: {
                                HStack {
                                    Text(range.rawValue)
                                        .font(AppTypography.bodyMedium)
                                        .foregroundStyle(AppColors.primaryText)
                                    Spacer()
                                    Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(isSelected ? AppColors.primaryGreen : AppColors.secondaryText)
                                }
                                .padding(.vertical, 8)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .fintechCard()

                Spacer()

                HStack(spacing: 12) {
                    Button {
                        viewModel.resetFilters()
                    } label: {
                        Text("Reset")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(AppColors.primaryText)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(AppColors.secondaryBackground)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }

                    Button {
                        dismiss()
                    } label: {
                        Text("Apply")
                            .font(.system(size: 15, weight: .bold))
                            .foregroundStyle(AppColors.mainBackground)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(AppColors.primaryGreen)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }
                }
            }
            .padding(AppMetrics.screenPadding)
            .background(AppColors.mainBackground)
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") { dismiss() }
                        .foregroundStyle(AppColors.primaryGreen)
                }
            }
        }
        .presentationDetents([.medium])
    }

    private func impactChip(title: String, impact: EventImpact?) -> some View {
        let isSelected = viewModel.selectedImpactFilter == impact
        let accent: Color = impact?.color ?? AppColors.primaryGreen
        return Button {
            viewModel.selectedImpactFilter = impact
        } label: {
            Text(title)
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(isSelected ? accent : AppColors.secondaryText)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 9)
                .background(isSelected ? accent.opacity(0.18) : AppColors.secondaryBackground)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .stroke(isSelected ? accent : AppColors.borderColor, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}
