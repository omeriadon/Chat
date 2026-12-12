//
//  Bubbles.swift
//  Chat
//
//  Created by Adon Omeri on 10/6/2025.
//

import Foundation
import SwiftUI

struct UserBubble: View {
    var text: AttributedString

    var body: some View {
        HStack {
            Spacer()
                .frame(width: 130)
            Text(text)
                .font(.callout)
                .padding()
                .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 25))
        }
        .padding(.vertical, 8)
    }
}

struct LLMBubble: View {
    var text: AttributedString

    var body: some View {
        HStack {
            Text(text)
                .font(.callout)
                .padding()
                .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 25))

            Spacer()
        }
        .padding(.vertical, 8)
    }
}

#Preview("UserBubble") {
    UserBubble(text: """
    Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque pulvinar felis ut felis gravida, at tempus erat posuere. Integer volutpat, magna in fermentum hendrerit, erat lectus dignissim nulla, nec hendrerit felis nisi nec lacus. Vivamus at nisi sed erat sodales feugiat. Donec pretium dui ut diam eleifend, at interdum magna scelerisque. Nam bibendum est eu diam vestibulum, nec facilisis metus porttitor. Nulla facilisi. Donec ac felis vel justo imperdiet ornare in a justo. Sed sed ligula a massa fermentum posuere.
    """)
}

#Preview("LLMBubble") {
    LLMBubble(text: """
    Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque pulvinar felis ut felis gravida, at tempus erat posuere. Integer volutpat, magna in fermentum hendrerit, erat lectus dignissim nulla, nec hendrerit felis nisi nec lacus. Vivamus at nisi sed erat sodales feugiat. Donec pretium dui ut diam eleifend, at interdum magna scelerisque. Nam bibendum est eu diam vestibulum, nec facilisis metus porttitor. Nulla facilisi. Donec ac felis vel justo imperdiet ornare in a justo. Sed sed ligula a massa fermentum posuere.
    """)
}

#Preview("Together") {
    let lorem = AttributedString("""
    Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque pulvinar felis ut felis gravida, at tempus erat posuere. Integer volutpat, magna in fermentum hendrerit, erat lectus dignissim nulla, nec hendrerit felis nisi nec lacus. Vivamus at nisi sed erat sodales feugiat. Donec pretium dui ut diam eleifend, at interdum magna scelerisque. Nam bibendum est eu diam vestibulum, nec facilisis metus porttitor. Nulla facilisi. Donec ac felis vel justo imperdiet ornare in a justo. Sed sed ligula a massa fermentum posuere.
    """)

    ScrollView {
        UserBubble(text: lorem)
        LLMBubble(text: lorem)
        UserBubble(text: lorem)
        LLMBubble(text: lorem)
        UserBubble(text: lorem)
        LLMBubble(text: lorem)
    }
    .padding()
}
