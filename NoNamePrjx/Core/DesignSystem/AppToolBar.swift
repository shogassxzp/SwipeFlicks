import SwiftUI

enum AppToolBar {}

extension AppToolBar {
    struct BackButton: ToolbarContent {
        let action: () -> Void

        var body: some ToolbarContent {
            if #available(iOS 26.0, *) {
                backButton
                    .sharedBackgroundVisibility(.hidden)
            } else {
                backButton
            }
        }

        private var backButton: some ToolbarContent {
            ToolbarItem(placement: .topBarLeading) {
                Button(action: action) {
                    Image(systemName: "chevron.backward")
                        .font(.headline.weight(.bold))
                        .foregroundStyle(Color.white.opacity(0.85))
                        .frame(width: 44, height: 44)
                        .background {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            Color.white.opacity(0.10),
                                            AppColors.surface.opacity(0.65),
                                            AppColors.accent.opacity(0.10),
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .strokeBorder(
                                    LinearGradient(
                                        colors: [
                                            Color.white.opacity(0.30),
                                            Color.white.opacity(0.10),
                                            AppColors.accent.opacity(0.35),
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 1
                                )
                        }
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Back")
            }
        }
    }
}

extension AppToolBar {
    struct Title: ToolbarContent {
        var text: String

        var body: some ToolbarContent {
            ToolbarItem(placement: .principal) {
                Text(text)
                    .foregroundStyle(.white)
                    .font(.title)
            }
        }
    }
}

#Preview {
    NavigationStack {
        AppBackground {
            EmptyView()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            AppToolBar.BackButton {
                print("Back tapped")
            }

            AppToolBar.Title(text: "Lobby")
        }
    }
}
