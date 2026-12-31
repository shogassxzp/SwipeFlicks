import SwiftUI

struct JoinRoomScreen: View {
    @State private var code: String = ""
    @State private var isLoading: Bool = false
    @State private var errorMessage: String? = nil
    @State private var joinedRoom: Room? = nil
    private let currentUserId = Participant.user2.id
    @FocusState var isTextFieldFocused: Bool
    private var isCodeValid: Bool {
        code.count == 6 && containsOnlyAllowedCharacters(code)
    }

    private var mockRoomService = MockRoomService()
    var body: some View {
        AppBackground {
            VStack(alignment: .center, spacing: 16) {
                Spacer()

                Text("Enter room code")
                    .font(.title2.bold())
                    .foregroundStyle(.white)

                HStack(alignment: .center) {
                    TextField("Code", text: $code)
                        .textInputAutocapitalization(.characters)
                        .foregroundStyle(.white)
                        .submitLabel(.done)
                        .focused($isTextFieldFocused)
                        .onSubmit { hideKeyboard() }
                        .padding()

                    Button(action: clearText) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(AppColors.secondaryText)
                    }
                    .buttonStyle(.plain)
                    .padding(.trailing)
                }
                .disabled(isLoading)
                .background(AppColors.surface)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(AppColors.accent, lineWidth: 1)
                )
                .frame(maxWidth: 260)

                Spacer()
                if let error = errorMessage {
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.footnote)
                        .padding(.horizontal)
                }
                Button {
                    errorMessage = nil
                    isLoading = true
                    Task { defer { isLoading = false }
                        do {
                            let room = try await mockRoomService.joinRoom(code: code, userId: currentUserId)
                            joinedRoom = room
                        } catch {
                            errorMessage = "Couldn't join the room. Check your connection and try again."
                            print("Ошибка поиска комнаты", error)
                        }
                    }
                } label: {
                    PrimaryButton(title: "Connect to room", systemImage: "play.fill", isLoading: isLoading)
                }
                .disabled(!isCodeValid || isLoading)
                .opacity(isCodeValid ? 1 : 0.4)
                .padding(.horizontal)
                
            }
        }
        .navigationTitle("Join room")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(item: $joinedRoom) { room in
            RoomLobbyScreen(creatorId: room.creatorId, currentUserId: currentUserId, roomCode: room.code)
            
        }
    }

    private func clearText() {
        code = ""
    }

    private func containsOnlyAllowedCharacters(_ code: String) -> Bool {
        let allowed = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
        for character in code {
            if !allowed.contains(character) {
                return false
            }
        }
        return true
    }

    private func hideKeyboard() {
        isTextFieldFocused = false
    }
}

#Preview {
    NavigationStack {
        JoinRoomScreen()
    }
}
