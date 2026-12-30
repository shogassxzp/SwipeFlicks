import SwiftUI

struct PrimaryButtonLabel: View {
    let title: String
    let systemImage: String
    var isLoading: Bool = false

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.headline)
            .foregroundStyle(.white)
            .opacity(isLoading ? 0 : 1)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(AppColors.accent)
            .overlay { if isLoading {
                ProgressView().tint(.white)
            }
            }
            .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

#Preview {
    VStack(spacing: 16) {
        PrimaryButtonLabel(
            title: "Let's choose",
            systemImage: "play.fill"
        )

        PrimaryButtonLabel(
            title: "Let's choose",
            systemImage: "play.fill",
            isLoading: true
        )
    }
    .padding()
}
