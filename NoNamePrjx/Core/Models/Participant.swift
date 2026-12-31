import Foundation

struct Participant: Identifiable {
    let id: String
    let name: String
}

extension Participant {
    static let user1 = Participant(id: "u1", name: "Игнат")
    static let user2 = Participant(id: "u2", name: "Ира")
    static let user3 = Participant(id: "u3", name: "Влад")
    static let user4 = Participant(id: "u4", name: "Александр")
}
