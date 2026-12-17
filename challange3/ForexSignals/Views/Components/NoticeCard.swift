import SwiftUI

struct NoticeCard: View {
    var title: String = "Notice"
    var message: String = "You can automatically copy the signals from our app to your MT5 account; for more details, please contact us via our Telegram live chat."
    var onTelegramTap: (() -> Void)? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(AppColors.darkGreen)
                        .frame(width: 28, height: 28)
                    Image(systemName: "megaphone.fill")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(AppColors.primaryGreen)
                }

                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(AppColors.primaryGreen)

                Spacer()

                if let onTelegramTap {
                    Button(action: onTelegramTap) {
                        HStack(spacing: 4) {
                            Image(systemName: "paperplane.fill")
                                .font(.system(size: 11, weight: .semibold))
                            Text("Telegram")
                                .font(.system(size: 11, weight: .bold))
                        }
                        .foregroundStyle(AppColors.primaryGreen)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(AppColors.darkGreen)
                        .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                }
            }

            Text(message)
                .font(.system(size: 13.5, weight: .regular))
                .foregroundStyle(AppColors.primaryText.opacity(0.9))
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .fintechCard(
            backgroundColor: AppColors.darkGreen.opacity(0.32),
            borderColor: AppColors.primaryGreen.opacity(0.85),
            cornerRadius: 20,
            padding: 15
        )
    }
}
