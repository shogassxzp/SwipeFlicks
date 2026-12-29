//
//  sourcecode.swift
//  NoNamePrjx
//
//  Created by Игнат Рогачевич on 3.04.26.
//

import SwiftUI

struct JoinRoomScreen: View {
    @State private var code: String = ""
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
                .background(AppColors.surface)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(AppColors.accent, lineWidth: 1)
                )
                .frame(maxWidth: 260)

                Spacer()

                Button {
                    Task {
                        do {
                           let room = try await mockRoomService.joinRoom(code: code, userId: "guest_1")
                            print(room.code, room.status.rawValue)
                        } catch {
                            print("Ошибка поиска комнаты", error)
                        }
                    }
                } label: {
                    PrimaryButtonLabel(title: "Let's choose", systemImage: "play.fill")
                }
                .disabled(!isCodeValid)
                .opacity(isCodeValid ? 1 : 0.4)
                .padding(.horizontal)
            }
        }
        .navigationTitle("Join room")
        .navigationBarTitleDisplayMode(.inline)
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
