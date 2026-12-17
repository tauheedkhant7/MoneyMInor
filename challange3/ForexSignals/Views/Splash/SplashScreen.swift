import SwiftUI

struct SplashScreen: View {
    let onFinished: () -> Void

    @State private var glowScale: CGFloat = 0.88
    @State private var glowOpacity: Double = 0.45
    @State private var contentOpacity: Double = 0
    @State private var progress: CGFloat = 0.08

    var body: some View {
        ZStack {
            AppColors.mainBackground
                .ignoresSafeArea()

            VStack {
                Spacer()

                // Center Royal Emblem with Subtle Emerald Glow
                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [
                                    AppColors.primaryGreen.opacity(0.28),
                                    AppColors.darkGreen.opacity(0.35),
                                    Color.clear
                                ],
                                center: .center,
                                startRadius: 20,
                                endRadius: 130
                            )
                        )
                        .frame(width: 260, height: 260)
                        .scaleEffect(glowScale)
                        .opacity(glowOpacity)

                    Circle()
                        .stroke(AppColors.royalGold.opacity(0.26), lineWidth: 1)
                        .frame(width: 156, height: 156)

                    CandlestickLogoView(size: 108, cornerRadius: 28)
                }

                VStack(spacing: 8) {
                    MoneyMinerWordmark(fontSize: 33, weight: .bold, design: .rounded)

                    Text("Forex Signals & Trading Tools")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(AppColors.secondaryText)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 5)
                        .background(AppColors.secondaryBackground.opacity(0.8))
                        .overlay(
                            Capsule()
                                .stroke(AppColors.goldBorder, lineWidth: 0.8)
                        )
                        .clipShape(Capsule())
                }
                .padding(.top, 14)

                Spacer()

                // Bottom Thin Gold-to-Emerald Progress Indicator + Initializing...
                VStack(spacing: 12) {
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(AppColors.secondaryBackground)
                            .frame(width: 190, height: 4)

                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [AppColors.royalGold, AppColors.brightGold, AppColors.primaryGreen],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: 190 * progress, height: 4)
                    }

                    Text("Initializing...")
                        .font(.system(size: 12.5, weight: .medium))
                        .foregroundStyle(AppColors.secondaryText)
                }
                .padding(.bottom, 44)
            }
            .opacity(contentOpacity)
        }
        .task {
            withAnimation(.easeOut(duration: 0.45)) {
                contentOpacity = 1
            }
            withAnimation(.easeInOut(duration: 1.4).repeatForever(autoreverses: true)) {
                glowScale = 1.08
                glowOpacity = 0.85
            }
            withAnimation(.easeInOut(duration: 1.65)) {
                progress = 1.0
            }

            try? await Task.sleep(for: .seconds(1.85))
            onFinished()
        }
    }
}
