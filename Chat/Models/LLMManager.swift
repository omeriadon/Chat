//
//  LLMManager.swift
//  Chat
//
//  Created by Adon Omeri on 10/6/2025.
//

import Foundation
import FoundationModels

class LLMManager {
    init() {
        let session = FoundationModels.LanguageModelSession()

        session.prewarm()
    }
}
