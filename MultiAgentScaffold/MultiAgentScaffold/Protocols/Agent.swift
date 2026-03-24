import Foundation

protocol Agent {
    var id: String { get }
    var name: String { get }
    
    func send(message: String, conversation: [Message]) async throws -> String
}
