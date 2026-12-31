import SwiftUI
import UIKit

struct RoomLobbyScreen: View {
    @State var participants = [Participant.user1, Participant.user2, Participant.user3,Participant.user4]
    @State var showsCopyConfirmation = false
    var creatorId: String
    var currentUserId: String
    var roomCode: String

    var body: some View {
        AppBackground {
            VStack(spacing: 12) {
                Text("Lobby")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                    .shadow(color: .gray, radius: 2)
                    .padding(.bottom)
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
                    }.padding(.horizontal, 32)

                VStack(alignment: .leading) {
                    Text("What we're picking")
                        .font(.title3)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                    HStack {
                        Text("Genres")
                            .font(.subheadline)
                            .foregroundStyle(AppColors.secondaryText)
                        Spacer()
                        if creatorId == currentUserId {
                            Button {} label: {
                                Text("Edit")
                                    .font(.subheadline)
                                    .foregroundStyle(AppColors.accent)
                            }
                        }
                    }
                    Text("Movie")
                        .font(.footnote)
                        .foregroundStyle(AppColors.secondaryText)
                    ScrollView(.horizontal) {
                        Text("Action • Adventure • Science Fiction • Thriller")
                            .lineLimit(1)
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(.white)
                    }
                    .scrollIndicators(.hidden)
                    HStack {
                        Text("Rating * 7.0+")
                        Text("2015-2026")
                    }
                    .font(.subheadline)
                    .foregroundStyle(AppColors.secondaryText)
                    Text("25 titles")
                        .font(.footnote)
                        .foregroundStyle(Color(red: 0.58, green: 0.94, blue: 0.76))
                }
                .padding()
                .background {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.075),
                                    AppColors.surface.opacity(0.65),
                                    AppColors.accent.opacity(0.085)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .strokeBorder(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.23),
                                    Color.white.opacity(0.08),
                                    AppColors.accent.opacity(0.32)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                }
                .padding(.horizontal, 32)

                HStack {
                    Text("Members")
                        .font(.headline)
                        .foregroundStyle(.white)

                    Text("\(participants.count)/4")
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                }.padding()

                ForEach(participants) { participant in
                    HStack(spacing: 8) {
                        Text(participant.name)
                            .font(.title.bold())
                            .foregroundStyle(.white)
                            .shadow(color: .gray, radius: 2)
                            .padding(.leading, 32)
                            .padding(.vertical, 4)

                        if participant.id == creatorId {
                            Text("• Host")
                                .font(.caption)
                                .shadow(color: .gray, radius: 1)
                                .foregroundStyle(.white)
                        } else if participant.id == currentUserId {
                            Text("• You")
                                .font(.caption)
                                .shadow(color: .gray, radius: 2)
                                .foregroundStyle(.white)
                        }

                        Spacer()

                        if creatorId == currentUserId && participant.id != currentUserId {
                            Button {
                                // Действие при нажатии
                            } label: {
                                Image(systemName: "ellipsis")
                                    .font(.largeTitle)
                                    .foregroundStyle(AppColors.accent)
                                    .shadow(color: .gray, radius: 4)
                            }
                            .padding()
                        }
                    }
                }
                Spacer()
                if creatorId == currentUserId {
                    Button {} label: {
                        PrimaryButton(title: "Start voting", systemImage: "play.fill")
                            .padding(.horizontal)
                    }

                } else {
                    HStack(spacing: 8) {
                        ProgressView()
                            .tint(AppColors.secondaryText)
                        Text("Waiting for the host to start…")
                            .font(.subheadline)
                            .foregroundStyle(AppColors.secondaryText)
                    }
                    .padding()
                    Button {} label: {
                        SecondaryButton(title: "Leave room", systemImage: "door.left.hand.open")
                            .padding(.horizontal)
                    }
                }
            }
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
    var user1 = Participant.user1
    var user2 = Participant.user2

    RoomLobbyScreen(creatorId: user1.id, currentUserId: user1.id, roomCode: "ABC222")
}

#Preview {
    var user1 = Participant.user1
    var user2 = Participant.user2

    RoomLobbyScreen(creatorId: user1.id, currentUserId: user2.id, roomCode: "ABC222")
}
