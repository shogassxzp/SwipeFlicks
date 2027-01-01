import SwiftUI

struct RoomLobbyScreen: View {
    @State var participants = [Participant.user1, Participant.user2, Participant.user3, Participant.user4]
    @State var isShowingConfirmationDialog = false
    @Environment(\.dismiss) var dismiss
    let creatorId: String
    let currentUserId: String
    let roomCode: String

    var body: some View {
        AppBackground {
            VStack(spacing: 12) {
                ScrollView {
                    RoomCodeCard(roomCode: roomCode)
                        .padding(.horizontal, 32)
                    pickingStack
                    membersSection
                }
                .scrollIndicators(.hidden)

                if creatorId == currentUserId {
                    Button {} label: {
                        PrimaryButton(title: "Start voting", systemImage: "play.fill")
                            .padding()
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
                    Button { isShowingConfirmationDialog = true } label: {
                        SecondaryButton(title: "Leave room", systemImage: "door.left.hand.open")
                            .padding()
                    }
                }
            }
        }
        .alert("Leave room?", isPresented: $isShowingConfirmationDialog) {
            Button("Cancel", role: .cancel) {}
            Button("Leave", role: .destructive) { dismiss() }
        } message: {
            Text("You’ll need to rejoin the room to vote.")
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            AppToolBar.BackButton { isShowingConfirmationDialog = true }
            AppToolBar.Title(text: "Lobby")
        }
    }

    @ViewBuilder
    private var membersSection: some View {
        HStack {
            Text("Members")
                .font(.headline)
                .foregroundStyle(.white)

            Text("\(participants.count)/4")
                .font(.subheadline.bold())
                .foregroundStyle(.white)
        }

        ForEach(participants) { participant in
            HStack(spacing: 8) {
                Text(participant.name)
                    .font(.title.bold())
                    .foregroundStyle(.white)
                    .shadow(color: .gray, radius: 2)
                    .padding(.leading, 32)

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
    }

    private var pickingStack: some View {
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
                            AppColors.accent.opacity(0.085),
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
                            AppColors.accent.opacity(0.32),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        }
        .padding(.horizontal, 32)
    }
}

#Preview {
    var user1 = Participant.user1
    var user2 = Participant.user2
    NavigationStack {
        RoomLobbyScreen(creatorId: user1.id, currentUserId: user1.id, roomCode: "ABC222")
            .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    var user1 = Participant.user1
    var user2 = Participant.user2
    NavigationStack {
        RoomLobbyScreen(creatorId: user1.id, currentUserId: user2.id, roomCode: "ZX98QP")
            .navigationBarTitleDisplayMode(.inline)
    }
}
