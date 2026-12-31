import SwiftUI

struct PrimaryButton: View {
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
                            Color.white.opacity(0.09),
                            AppColors.accent.opacity(0.08),
                            AppColors.accent.opacity(0.22)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .strokeBorder(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.35),
                            AppColors.accent.opacity(0.24),
                            AppColors.accent.opacity(0.6)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        }
        .overlay {
            if isLoading {
                ProgressView()
                    .tint(AppColors.accent)
            }
        }
    }
}

#Preview("Emerald Glass") {
    AppBackground {
        VStack(spacing: 28) {
            PrimaryButton(
                title: "Start voting",
                systemImage: "play.fill"
            )
            PrimaryButton(
                title: "Start voting",
                systemImage: "play.fill",
                isLoading: true
            )
        }
        .padding()
    }
}
