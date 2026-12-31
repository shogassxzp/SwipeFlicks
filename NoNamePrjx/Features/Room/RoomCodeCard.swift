import SwiftUI
import UIKit

struct RoomCodeCard: View {
    @State var showsCopyConfirmation = false
    let roomCode: String
    
    var body: some View {
        VStack(alignment: .center, spacing: 16) {
            Text("Room code")
                .foregroundStyle(AppColors.secondaryText)
            HStack(spacing: 16) {
                Spacer()
                Text(roomCode)
                    .font(.system(.title2, design: .monospaced, weight: .semibold))
                    .tracking(3)
                    .foregroundStyle(.white)
                Button(action: copyToClipboard) {
                    Image(systemName: showsCopyConfirmation ? "checkmark" : "doc.on.doc")
                        .foregroundStyle(AppColors.accent)
                        .contentTransition(.symbolEffect(.replace))
                        .animation(.default, value: showsCopyConfirmation)
                        .frame(width: 32, height: 32)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel("Copy room code")
                Spacer()
            }.padding()
                .background {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color.black.opacity(0.32))
                        .strokeBorder(Color.white.opacity(0.15), lineWidth: 1)
                }
                .padding(.horizontal, 32)
        }.padding()
            .background {
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(0.09),
                                AppColors.accent.opacity(0.045),
                                AppColors.accent.opacity(0.19),
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .strokeBorder(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(0.35),
                                AppColors.accent.opacity(0.18),
                                AppColors.accent.opacity(0.55),
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            }
    }
    
    private func copyToClipboard() {
        UIPasteboard.general.string = roomCode

        guard !showsCopyConfirmation else { return }

        showsCopyConfirmation = true

        Task {
            try? await Task.sleep(for: .milliseconds(1500))
            showsCopyConfirmation = false
        }
    }
}

#Preview {
    AppBackground {
        RoomCodeCard(roomCode: "AB222C")
    }
}
