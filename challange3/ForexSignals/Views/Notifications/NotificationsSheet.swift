import SwiftUI

struct NotificationsSheet: View {
    @Bindable var appViewModel: AppViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 12) {
                    ForEach(appViewModel.notifications) { item in
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: item.icon)
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundStyle(item.accentColor)
                                .frame(width: 38, height: 38)
                                .background(item.accentColor.opacity(0.15))
                                .clipShape(Circle())

                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text(item.title)
                                        .font(.system(size: 14.5, weight: .bold))
                                        .foregroundStyle(AppColors.primaryText)
                                    Spacer()
                                    if !item.isRead {
                                        Circle()
                                            .fill(AppColors.primaryGreen)
                                            .frame(width: 8, height: 8)
                                    }
                                }

                                Text(item.message)
                                    .font(.system(size: 13))
                                    .foregroundStyle(AppColors.secondaryText)
                                    .fixedSize(horizontal: false, vertical: true)

                                Text(item.time)
                                    .font(.system(size: 11, weight: .medium))
                                    .foregroundStyle(AppColors.secondaryText.opacity(0.8))
                                    .padding(.top, 2)
                            }
                        }
                        .fintechCard(
                            borderColor: item.isRead ? AppColors.borderColor : AppColors.primaryGreen.opacity(0.55)
                        )
                    }
                }
                .padding(AppMetrics.screenPadding)
            }
            .background(AppColors.mainBackground)
            .navigationTitle("Notifications")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(AppColors.mainBackground, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    if appViewModel.unreadNotificationsCount > 0 {
                        Button("Mark All Read") {
                            appViewModel.markAllNotificationsRead()
                        }
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(AppColors.primaryGreen)
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundStyle(AppColors.primaryGreen)
                }
            }
        }
    }
}
