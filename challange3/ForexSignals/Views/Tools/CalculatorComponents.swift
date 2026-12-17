import SwiftUI

struct CalculatorPairSelector: View {
    @Binding var selectedPair: PairSpec

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text("CURRENCY PAIR")
                    .font(AppTypography.sectionTitle)
                    .foregroundStyle(AppColors.secondaryText)
                Text(selectedPair.id)
                    .font(AppTypography.numericMedium)
                    .foregroundStyle(AppColors.primaryText)
            }

            Spacer(minLength: 8)

            Picker("Currency Pair", selection: $selectedPair) {
                ForEach(PairSpec.presets) { pair in
                    Text(pair.id).tag(pair)
                }
            }
            .pickerStyle(.menu)
            .tint(AppColors.primaryGreen)
            .accessibilityLabel("Currency Pair")
            .frame(minHeight: 44)
        }
        .fintechCard()
    }
}

struct CalculatorInputField: View {
    let label: String
    let suffix: String
    @Binding var text: String
    var quickPresets: [String] = []

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 12.5, weight: .semibold))
                .foregroundStyle(AppColors.secondaryText)

            HStack {
                TextField("0", text: $text)
                    .keyboardType(.decimalPad)
                    .font(AppTypography.numericMedium)
                    .foregroundStyle(AppColors.primaryText)

                if !suffix.isEmpty {
                    Text(suffix)
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(AppColors.secondaryText)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(AppColors.cardBackground)
                        .clipShape(Capsule())
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 11)
            .background(AppColors.secondaryBackground)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(AppColors.borderColor, lineWidth: 1)
            )

            if !quickPresets.isEmpty {
                HStack(spacing: 6) {
                    ForEach(quickPresets, id: \.self) { preset in
                        Button {
                            text = preset
                        } label: {
                            Text(preset)
                                .font(.system(size: 11.5, weight: .semibold, design: .rounded))
                                .foregroundStyle(text == preset ? AppColors.primaryGreen : AppColors.secondaryText)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(text == preset ? AppColors.darkGreen : AppColors.secondaryBackground)
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }
}

struct CalculatorResultHero: View {
    let title: String
    let value: String
    let subtitle: String
    var accentColor: Color = AppColors.primaryGreen

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title.uppercased())
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColors.secondaryText)

            Text(value)
                .font(.system(size: 32, weight: .bold, design: .rounded).monospacedDigit())
                .foregroundStyle(accentColor)

            Text(subtitle)
                .font(AppTypography.caption)
                .foregroundStyle(AppColors.secondaryText)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .fintechCard(
            backgroundColor: AppColors.darkGreen.opacity(0.28),
            borderColor: accentColor.opacity(0.65)
        )
    }
}
