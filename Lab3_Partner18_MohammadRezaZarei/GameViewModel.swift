// Lab# 3 – Partner 18 (solo)
// Group # Partner 18
// Student: Mohammad Reza Zarei
// Date: 2025-11-02
// File: GameViewModel.swift

import SwiftUI

class GameViewModel: ObservableObject {
    @Published private var model = GameViewModel.createMemoryGame()
/* mojis
    static func createMemoryGame() -> MemoryGame<String> {
        let emojis = ["🌸","🌼","🌺","🌻","🌷","🌹","🪻","🌱"]
        return MemoryGame<String>(numberOfPairsOfCards: 8) { index in
            emojis[index % emojis.count]
        }
    }
*/
    
    // Build pairs from asset image names
    static func createMemoryGame() -> MemoryGame<String> {
        let images = ["flower1", "flower2", "flower3", "flower4", "flower5", "flower6", "flower7", "flower8", "flower9", "flower10", "flower11", "flower12"]
        return MemoryGame<String>(numberOfPairsOfCards: min(8, images.count)) { index in
            images[index % images.count]
        }
    }

    var cards: [MemoryGame<String>.Card] { model.cards }

    func choose(_ card: MemoryGame<String>.Card) {
        model.choose(card)
        objectWillChange.send()
    }

    func shuffle() {
        model = GameViewModel.createMemoryGame()
        objectWillChange.send()
    }

    func restart() {
        model = GameViewModel.createMemoryGame()
        objectWillChange.send()
    }
}
