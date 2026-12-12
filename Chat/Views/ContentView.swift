//
//  ContentView.swift
//  Chat
//
//  Created by Adon Omeri on 10/6/2025.
//

import FoundationModels
import SwiftData
import SwiftUI

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var chats: [Chat]
    @State private var selectedChat: Chat? = nil

    private let model = SystemLanguageModel.default

    @State private var newName = ""
    @State private var showingRenameAlert = false
    @State private var chatToRename: Chat?

    var body: some View {
        NavigationSplitView {
            List(selection: $selectedChat) {
                if chats.isEmpty {
                    ContentUnavailableView("No chats", systemImage: "bubble.left.and.bubble.right")
                } else {
                    Section {
                        ForEach(chats) { chat in
                            NavigationLink(value: chat) {
                                VStack(alignment: .leading) {
                                    Text(chat.name)
                                        .font(.headline)

                                    if let last = chat.content.last {
                                        Text(last.content)
                                            .lineLimit(2)
                                            .font(.footnote)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                            .swipeActions(edge: .trailing) {
                                Button {
                                    guard let index = chats.firstIndex(where: { $0.id == chat.id }) else { return }
                                    let chatToDelete = chats[index]
                                    modelContext.delete(chatToDelete)
                                    do {
                                        try modelContext.save()
                                    } catch {
                                        print("Failed to delete chat: \(error)")
                                    }
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                        .tint(.red)
                                }

                                Button {
                                    chatToRename = chat
                                    showingRenameAlert = true
                                } label: {
                                    Label("Rename", systemImage: "pencil")
                                        .tint(.blue)
                                }
                            }
                        }
                        #if os(iOS)
                        .onDelete(perform: deleteChat)
                        #endif
                    }
                }
            }
            .navigationSplitViewColumnWidth(min: 180, ideal: 200)
            .toolbar {
                #if os(iOS)
                    ToolbarItem(placement: .navigationBarTrailing) {
                        EditButton()
                    }

                    ToolbarItem {
                        Button(action: addChat) {
                            Label("New Chat", systemImage: "plus")
                        }
                    }
                #endif // os(iOS)
            }
            .navigationTitle("Chats")
        } detail: {
            Group {
                if let chat = selectedChat {
                    ChatDetailView(chat: chat)
                        .backgroundExtensionEffect()
                } else {
                    Text("Select a chat")
                        .foregroundStyle(.secondary)
                }
            }
            .toolbar {
                ToolbarItem {
                    Button(action: addChat) {
                        Label("New Chat", systemImage: "plus")
                    }
                }
            }
        }
        .alert("Rename Chat", isPresented: $showingRenameAlert) {
            TextField("Chat Name", text: $newName)
            Button("Cancel", role: .cancel) {}
            Button("Rename") {
                if let chat = chatToRename {
                    chat.name = newName
                    do {
                        try modelContext.save()
                    } catch {
                        print("Failed to rename chat: \(error)")
                    }
                }
                newName = ""
                chatToRename = nil
            }
        }
    }

    private func addChat() {
        let newChat = Chat(content: [], name: "New Chat")
        modelContext.insert(newChat)
        selectedChat = newChat
    }

    private func deleteChat(offsets: IndexSet) {
        for index in offsets {
            let chat = chats[index]
            if chat.id == selectedChat?.id { selectedChat = nil }
            modelContext.delete(chat)
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container: ModelContainer = try! ModelContainer(
        for: Chat.self,
        ChatMessage.self,
        configurations: config
    )
    let sample = Chat(content: [
        ChatMessage(timestamp: .now, content: "Hello", sender: .llm),
        ChatMessage(timestamp: .now, content: "World", sender: .user),
    ], name: "Sample")
    container.mainContext.insert(sample)
    return ContentView()
        .modelContainer(container)
}
