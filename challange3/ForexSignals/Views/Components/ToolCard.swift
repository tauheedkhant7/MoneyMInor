import SwiftUI

struct ToolCard: View {
    let tool: ToolItem

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(tool.iconBackground)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(tool.iconColor.opacity(0.32), lineWidth: 1)
                        )
                    Image(systemName: tool.iconName)
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(tool.iconColor)
                }
                .frame(width: 46, height: 46)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(AppColors.royalGold.opacity(0.75))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(tool.title)
                    .font(.system(size: 15.5, weight: .bold))
                    .foregroundStyle(AppColors.primaryText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.9)

                Text(tool.description)
                    .font(.system(size: 12, weight: .regular))
                    .foregroundStyle(AppColors.secondaryText)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, minHeight: 132, alignment: .topLeading)
        .fintechCard(
            backgroundColor: AppColors.cardBackground,
            borderColor: AppColors.borderColor,
            cornerRadius: 20,
            padding: 15
        )
    }
}
