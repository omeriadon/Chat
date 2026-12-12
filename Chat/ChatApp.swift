//
//  ChatApp.swift
//  Chat
//
//  Created by Adon Omeri on 10/6/2025.
//

import SwiftData
import SwiftUI

@main
struct ChatApp: App {
	var body: some Scene {
		WindowGroup {
			ContentView()
		}
		.modelContainer(for: [Chat.self, ChatMessage.self])
	}
}
