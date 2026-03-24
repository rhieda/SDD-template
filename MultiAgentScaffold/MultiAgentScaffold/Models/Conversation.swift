import Foundation

struct Conversation {
    let id: UUID
    var messages: [Message]
    let agent: Agent
}
