import SwiftUI

struct EconomicCalendarScreen: View {
    @Bindable var viewModel: NewsCalendarViewModel

    var body: some View {
        NewsCalendarContentView(viewModel: viewModel, showSegmentedControl: false)
            .padding(.top, 8)
            .background(AppColors.mainBackground)
            .navigationTitle("Economic Calendar")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(AppColors.mainBackground, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .sheet(isPresented: $viewModel.showFilterSheet) {
                CalendarFilterSheet(viewModel: viewModel)
            }
    }
}
