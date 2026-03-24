import Foundation

struct Message {
    let id: UUID
    let content: String
    let sender: Sender
}

enum Sender {
    case user
    case agent
}
