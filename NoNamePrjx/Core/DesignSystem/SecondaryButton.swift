import SwiftUI

struct SecondaryButton: View {
    let title: String
    let systemImage: String
    var isLoading: Bool = false

    var body: some View {
        Label {
            Text(title)
                .foregroundStyle(AppColors.secondaryText)
                .font(.headline)
        } icon: {
            Image(systemName: systemImage)
                .foregroundStyle(AppColors.secondaryText)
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
                            Color.white.opacity(0.08),
                            Color.white.opacity(0.035)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .strokeBorder(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.24),
                            Color.white.opacity(0.10),
                            Color.white.opacity(0.16)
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
                    .tint(AppColors.secondaryText)
            }
        }
    }
}

#Preview("Primary and secondary") {
    AppBackground {
        VStack(spacing: 14) {
            SecondaryButton(
                title: "Invite friends",
                systemImage: "person.badge.plus"
            )
            SecondaryButton(
                title: "Invite friends",
                systemImage: "person.badge.plus",
                isLoading: true
            )
        }
        .padding()
    }
}
