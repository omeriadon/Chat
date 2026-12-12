//
//  ChatMessage+Chat.swift
//  Chat
//
//  Created by Adon Omeri on 10/6/2025.
//

import Foundation
import SwiftData

@Model
final class ChatMessage {
    var id: UUID = UUID()
    var timestamp: Date
    var content: String
    var sender: Sender

    // Add relationship back to Chat
    var chat: Chat?

    init(timestamp: Date, content: String, sender: Sender) {
        self.timestamp = timestamp
        self.content = content
        self.sender = sender
    }
}

enum Sender: String, Codable {
    case llm, user

    var description: String {
        switch self {
        case .llm:
            return "LLM"
        case .user:
            return "User"
        }
    }
}

@Model
final class Chat {
    var id: UUID = UUID()

    // Use @Relationship for proper SwiftData handling
    @Relationship(deleteRule: .cascade, inverse: \ChatMessage.chat)
    var content: [ChatMessage] = []

    var name: String

    init(content: [ChatMessage] = [], name: String) {
        self.content = content
        self.name = name
    }
}
