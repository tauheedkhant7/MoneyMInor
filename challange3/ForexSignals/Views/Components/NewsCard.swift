import SwiftUI

struct NewsCard: View {
    let item: NewsItem

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Text(item.category.uppercased())
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(AppColors.primaryGreen)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(AppColors.darkGreen)
                    .clipShape(Capsule())

                Text(item.source)
                    .font(.system(size: 11.5, weight: .medium))
                    .foregroundStyle(AppColors.secondaryText)

                Spacer(minLength: 4)

                HStack(spacing: 4) {
                    Image(systemName: "clock")
                        .font(.system(size: 10))
                    Text(item.publishedAt)
                        .font(.system(size: 11.5, weight: .medium))
                }
                .foregroundStyle(AppColors.secondaryText)
            }

            Text(item.headline)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(AppColors.primaryText)
                .fixedSize(horizontal: false, vertical: true)

            Text(item.summary)
                .font(.system(size: 13.5, weight: .regular))
                .foregroundStyle(AppColors.secondaryText)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .fintechCard(
            backgroundColor: AppColors.cardBackground,
            borderColor: AppColors.borderColor,
            cornerRadius: 18,
            padding: 15
        )
        .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .accessibilityElement(children: .combine)
        .accessibilityHint("Opens article details")
    }
}

struct NewsDetailScreen: View {
    let item: NewsItem

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text(item.category.uppercased())
                    .font(.caption.weight(.bold))
                    .foregroundStyle(AppColors.primaryGreen)

                Text(item.headline)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(AppColors.primaryText)
                    .fixedSize(horizontal: false, vertical: true)

                HStack(spacing: 8) {
                    Text(item.source)
                    Text("•")
                    Text(item.publishedAt)
                }
                .font(.subheadline)
                .foregroundStyle(AppColors.secondaryText)

                Divider()
                    .overlay(AppColors.borderColor)

                Text(item.summary)
                    .font(.body)
                    .foregroundStyle(AppColors.primaryText)
                    .lineSpacing(5)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(AppMetrics.screenPadding)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(AppColors.mainBackground)
        .navigationTitle("Article")
        .navigationBarTitleDisplayMode(.inline)
    }
}
