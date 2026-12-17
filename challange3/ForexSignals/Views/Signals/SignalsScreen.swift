import SwiftUI

struct SignalsScreen: View {
    @Bindable var appViewModel: AppViewModel
    @Bindable var viewModel: SignalsViewModel

    var body: some View {
        VStack(spacing: 0) {
            Picker("Signal status", selection: $viewModel.selectedTab) {
                ForEach(SignalsTab.allCases) { tab in
                    Text(tab == .active ? "Active" : "Closed").tag(tab)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, AppMetrics.screenPadding)
            .padding(.top, 8)
            .accessibilityLabel("Signal status")

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: AppMetrics.sectionSpacing) {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("Signal Engine")
                                .font(.headline)
                                .foregroundStyle(AppColors.primaryText)
                            Spacer()
                            Label("DEMO", systemImage: "testtube.2")
                                .font(.caption2.weight(.bold))
                                .foregroundStyle(AppColors.royalGold)
                        }
                        Text("Synthetic historical candles · not live market data")
                            .font(.caption)
                            .foregroundStyle(AppColors.secondaryText)
                        SignalAnalysisCard(analysis: viewModel.currentAnalysis) {
                            appViewModel.selectedSignalAnalysis = viewModel.currentAnalysis
                        }
                    }

                    VStack(alignment: .leading, spacing: AppMetrics.itemSpacing) {
                        Text(viewModel.selectedTab == .active ? "Active examples" : "Closed examples")
                            .font(.headline)
                            .foregroundStyle(AppColors.primaryText)

                        ForEach(viewModel.displayedSignals) { signal in
                            SignalCard(signal: signal, showExtendedDetails: true) {
                                appViewModel.selectedSignalForDetail = signal
                            }
                        }
                    }
                }
                .padding(.horizontal, AppMetrics.screenPadding)
                .padding(.top, 14)
                .padding(.bottom, 24)
            }
        }
        .background(AppColors.mainBackground)
        .navigationTitle("Signals")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            AppToolbarActions(appViewModel: appViewModel)
        }
    }
}
