//
//  ChatDetailView.swift
//  Chat
//
//  Created by Adon Omeri on 11/6/2025.
//

import ColorfulX
import SwiftData
import SwiftUI

struct ChatDetailView: View {
    @Environment(\.modelContext) private var modelContext

    var chat: Chat

    @State var presets = ColorfulPreset.appleIntelligence

    @State var text = ""

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                ForEach(chat.content, id: \.id) { message in
                    if message.sender == .llm {
                        LLMBubble(text: AttributedString(message.content))
                    } else {
                        UserBubble(text: AttributedString(message.content))
                    }
                }
            }
            .padding(.horizontal)
        }
        .background(
            ColorfulView(color: $presets)
                .ignoresSafeArea()
                .opacity(0.7)
        )
        .safeAreaInset(edge: .bottom) {
            HStack {
                TextField("Type something...", text: $text)
                    .onSubmit {
                        addMessage("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed tincidunt nulla at lectus suscipit, in pretium nulla posuere. Ut sagittis, erat nec vestibulum luctus, justo metus tincidunt neque, ac laoreet risus magna id sem. Vestibulum eu purus in risus varius tristique non et felis. Proin tincidunt justo id urna hendrerit, at tempus ipsum convallis.")
                    }
                    .textFieldStyle(.plain)
                    .padding()
                    .background(Material.ultraThinMaterial)

                Button {
                    addMessage("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed tincidunt nulla at lectus suscipit, in pretium nulla posuere.")
                    text = ""
                } label: {
                    Image(systemName: "arrow.up")
                        .font(.headline)
                        .bold()
                        .imageScale(.large)
                        .tint(.blue)
                        .padding()
                }
            }
            .padding()
            .background(Material.ultraThinMaterial)
        }
        .navigationTitle(chat.name)
    }

    private func addMessage(_ message: String) {
        let chatMessage = ChatMessage(timestamp: .now, content: message, sender: .user)

        // Set the relationship
        chatMessage.chat = chat

        // Insert the message into the context
        modelContext.insert(chatMessage)

        // Add to chat's content array
        chat.content.append(chatMessage)

        // Save the context
        do {
            try modelContext.save()
        } catch {
            print("Failed to save message: \(error)")
        }
    }
}
