import SwiftUI

struct PrimaryButtonLabel: View {
    let title: String
    let systemImage: String
    var isLoading: Bool = false

    var body: some View {
        Label {
            Text(title)
                .foregroundStyle(.white)
                .font(.headline)
        } icon: {
            Image(systemName: systemImage)
                .foregroundStyle(Color.white)
                .font(.headline)
        }
        .opacity(isLoading ? 0 : 1)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background {
            RoundedRectangle(cornerRadius: 18)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.1),
                            AppColors.accent.opacity(0.09),
                            AppColors.accent.opacity(0.22),
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
        }
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.65),
                            AppColors.accent.opacity(0.55),
                            Color.white.opacity(0.4),
                            AppColors.accent.opacity(0.90),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
                .shadow(color: AppColors.accent.opacity(0.4), radius: 8)
        }
        .overlay { if isLoading {
            ProgressView()
                .tint(AppColors.accent)
                .shadow(color: .white.opacity(0.8), radius: 2)
        }
        }
    }
}

#Preview("Emerald Glass") {
    AppBackground {
        VStack(spacing: 28) {
            PrimaryButtonLabel(
                title: "Start voting",
                systemImage: "play.fill"
            )
            PrimaryButtonLabel(
                title: "Start voting",
                systemImage: "play.fill",
                isLoading: true
            )
        }
        .padding()
    }
}
