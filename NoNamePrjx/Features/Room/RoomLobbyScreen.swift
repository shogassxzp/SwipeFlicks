import SwiftUI

struct RoomLobbyScreen: View {
    @State var participants = [Participant.user1, Participant.user2, Participant.user3]
    var creatorId: String
    var currentUserId: String

    var body: some View {
        AppBackground {
            VStack(spacing: 12) {
                Text("Waiting room")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                    .shadow(color: .gray, radius: 2)
                    .padding()
                Text("Waiting start from creator")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                    .shadow(color: .gray, radius: 2)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 50)

                Text("Members")
                    .font(.title.bold())
                    .foregroundStyle(.white)
                    .shadow(color: .gray, radius: 2)
                    .underline()
                ForEach(participants) { participant in
                    HStack(spacing: 8) {
                        Text(participant.name)
                            .font(.title.bold())
                            .foregroundStyle(.white)
                            .shadow(color: .gray, radius: 2)
                            .padding(.leading, 32)
                            .padding(.vertical, 4)

                        if participant.id == creatorId {
                            Text("• Creator")
                                .font(.title3.bold())
                                .shadow(color: .gray, radius: 2)
                                .foregroundStyle(.white)
                        } else if participant.id == currentUserId {
                            Text("• You")
                                .font(.title3.bold())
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
                                    .foregroundStyle(.green)
                                    .shadow(color: .gray, radius: 4)
                            }
                            .padding()
                        }
                    }
                }
                Spacer()
                if creatorId == currentUserId {
                    PrimaryButtonLabel(title: "Let's choose", systemImage: "flag.checkered.2.crossed")
                        .padding(.horizontal)
                } else {
                    ProgressView()
                        .controlSize(.large)
                        .scaleEffect(1)
                        .tint(.green)
                        .shadow(color:.white,radius: 16)
                }
            }
        }
    }
}

#Preview {
    var user1 = Participant.user1
    var user2 = Participant.user2

    RoomLobbyScreen(creatorId: user1.id, currentUserId: user1.id)
}

#Preview {
    var user1 = Participant.user1
    var user2 = Participant.user2

    RoomLobbyScreen(creatorId: user1.id, currentUserId: user2.id)
}
