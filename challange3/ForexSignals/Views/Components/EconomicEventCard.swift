import SwiftUI

struct EconomicEventCard: View {
    let event: EconomicEvent

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 10) {
                Text(event.countryFlag)
                    .font(.system(size: 24))
                    .frame(width: 36, height: 36)
                    .background(AppColors.secondaryBackground)
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 6) {
                        Text(event.countryName)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(AppColors.secondaryText)

                        Text("•")
                            .foregroundStyle(AppColors.secondaryText)

                        Text(event.time)
                            .font(.system(size: 12, weight: .medium))
                            .foregroundStyle(AppColors.secondaryText)
                    }

                    Text(event.title)
                        .font(.system(size: 15.5, weight: .bold))
                        .foregroundStyle(AppColors.primaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 8)

                Text(event.impact.rawValue)
                    .font(AppTypography.badge)
                    .foregroundStyle(event.impact.color)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 5)
                    .background(event.impact.backgroundColor)
                    .clipShape(Capsule())
            }

            if event.actual != nil || event.forecast != nil || event.previous != nil {
                HStack(spacing: 8) {
                    valueBox(title: "Actual", value: event.actual ?? "--", isPrimary: event.actual != nil)
                    valueBox(title: "Forecast", value: event.forecast ?? "--", isPrimary: false)
                    valueBox(title: "Previous", value: event.previous ?? "--", isPrimary: false)
                }
            }
        }
        .fintechCard(
            backgroundColor: AppColors.cardBackground,
            borderColor: AppColors.borderColor,
            cornerRadius: 18,
            padding: 14
        )
    }

    private func valueBox(title: String, value: String, isPrimary: Bool) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title)
                .font(.system(size: 10.5, weight: .medium))
                .foregroundStyle(AppColors.secondaryText)
            Text(value)
                .font(.system(size: 13.5, weight: .bold, design: .rounded).monospacedDigit())
                .foregroundStyle(isPrimary ? AppColors.primaryGreen : AppColors.primaryText)
                .lineLimit(1)
                .minimumScaleFactor(0.85)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background(AppColors.secondaryBackground.opacity(0.75))
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}
