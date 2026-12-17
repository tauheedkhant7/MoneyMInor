import SwiftUI

struct StatisticCard: View {
    let title: String
    let value: String
    var accentColor: Color = AppColors.primaryText
    var iconName: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(AppTypography.statLabel)
                .foregroundStyle(AppColors.secondaryText)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)

            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(value)
                    .font(AppTypography.statValue)
                    .foregroundStyle(accentColor)
                    .minimumScaleFactor(0.8)
                    .lineLimit(1)

                if let iconName {
                    Image(systemName: iconName)
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(accentColor.opacity(0.85))
                }
            }
        }
        .frame(maxWidth: .infinity, minHeight: 62, alignment: .leading)
        .fintechCard(
            backgroundColor: AppColors.cardBackground,
            borderColor: AppColors.borderColor,
            cornerRadius: 18,
            padding: 12
        )
    }
}
