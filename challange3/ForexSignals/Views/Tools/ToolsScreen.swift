import SwiftUI

struct ToolsScreen: View {
    @Bindable var appViewModel: AppViewModel
    @Bindable var toolsViewModel: ToolsViewModel
    @Bindable var newsCalendarViewModel: NewsCalendarViewModel

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: AppMetrics.sectionSpacing) {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Trading Calculators & Utilities")
                                .font(.headline)
                                .foregroundStyle(AppColors.primaryText)

                            LazyVGrid(columns: columns, spacing: 12) {
                                ForEach(toolsViewModel.tools) { tool in
                                    NavigationLink(value: tool.destination) {
                                        ToolCard(tool: tool)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, AppMetrics.screenPadding)
                    .padding(.top, 8)
                    .padding(.bottom, 24)
                }
            }
            .background(AppColors.mainBackground)
            .navigationTitle("Tools")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                AppToolbarActions(appViewModel: appViewModel)
            }
            .navigationDestination(for: ToolDestination.self) { destination in
                switch destination {
                case .pipCalculator:
                    PipCalculatorScreen(viewModel: toolsViewModel)
                case .lotCalculator:
                    LotCalculatorScreen(viewModel: toolsViewModel)
                case .riskCalculator:
                    RiskCalculatorScreen(viewModel: toolsViewModel)
                case .tradingSessions:
                    TradingSessionsScreen(viewModel: toolsViewModel)
                case .economicCalendar:
                    EconomicCalendarScreen(viewModel: newsCalendarViewModel)
                case .currencyStrength:
                    CurrencyStrengthScreen(viewModel: toolsViewModel)
                }
            }
        }
    }
}
