import SwiftUI

struct RootView: View {
    @AppStorage(ThemeManager.appearanceStorageKey) private var appearanceRawValue = AppearancePreference.dark.rawValue
    @State private var appViewModel = AppViewModel()
    @State private var signalsViewModel = SignalsViewModel()
    @State private var newsCalendarViewModel = NewsCalendarViewModel()
    @State private var toolsViewModel = ToolsViewModel()

    var body: some View {
        Group {
            if appViewModel.showSplash {
                SplashScreen {
                    appViewModel.completeSplash()
                }
                .transition(.opacity)
            } else {
                mainShell
                    .transition(.opacity)
            }
        }
        .background(AppColors.mainBackground.ignoresSafeArea())
        .preferredColorScheme(ThemeManager.preferredColorScheme(for: appearanceRawValue))
    }

    private var mainShell: some View {
        TabView(selection: $appViewModel.selectedTab) {
            NavigationStack {
                HomeScreen(appViewModel: appViewModel, signalsViewModel: signalsViewModel)
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            .tag(MainTab.home)

            NavigationStack {
                SignalsScreen(appViewModel: appViewModel, viewModel: signalsViewModel)
            }
            .tabItem {
                Label("Signals", systemImage: "chart.bar.fill")
            }
            .tag(MainTab.signals)

            NavigationStack {
                NewsCalendarScreen(appViewModel: appViewModel, viewModel: newsCalendarViewModel)
            }
            .tabItem {
                Label("News", systemImage: "newspaper.fill")
            }
            .tag(MainTab.news)

            ToolsScreen(
                appViewModel: appViewModel,
                toolsViewModel: toolsViewModel,
                newsCalendarViewModel: newsCalendarViewModel
            )
            .tabItem {
                Label("Tools", systemImage: "wrench.and.screwdriver.fill")
            }
            .tag(MainTab.tools)
        }
        .tint(AppColors.primaryGreen)
        .onAppear {
            signalsViewModel.updateRiskPercentage(appViewModel.accountRiskPercentage)
        }
        .sheet(isPresented: $appViewModel.showPremiumScreen) {
            PremiumScreen(appViewModel: appViewModel)
        }
        .sheet(isPresented: $appViewModel.showSettingsScreen) {
            SettingsScreen(
                appViewModel: appViewModel,
                signalsViewModel: signalsViewModel,
                appearanceRawValue: $appearanceRawValue
            )
        }
        .sheet(isPresented: $appViewModel.showNotificationsSheet) {
            NotificationsSheet(appViewModel: appViewModel)
        }
        .sheet(item: $appViewModel.activeDrawerSheet) { sheet in
            DrawerDetailSheetView(sheetType: sheet)
        }
        .sheet(item: $appViewModel.selectedSignalForDetail) { signal in
            SignalDetailSheet(signal: signal)
        }
        .sheet(item: $appViewModel.selectedSignalAnalysis) { analysis in
            TechnicalSignalDetailSheet(analysis: analysis)
        }
    }
}
