// Lab# 3 – Partner 18 (solo)
// Group # Partner 18
// Student: Mohammad Reza Zarei
// Date: 2025-11-02
// File: MemoryGame.swift

import Foundation

struct MemoryGame<CardContent: Equatable> {
    private(set) var cards: [Card]
    private(set) var numberOfPairs: Int

    struct Card: Identifiable {
        var content: CardContent
        var isFaceUp: Bool = false
        var isMatched: Bool = false
        var id: Int
    }

    mutating func choose(_ card: Card) {
        if let index = cards.firstIndex(where: { $0.id == card.id }),
           !cards[index].isMatched {
            if let potentialMatchIndex = indexOfTheOneAndOnlyFaceUpCard,
               potentialMatchIndex != index {
                if cards[potentialMatchIndex].content == cards[index].content {
                    cards[potentialMatchIndex].isMatched = true
                    cards[index].isMatched = true
                }
                cards[index].isFaceUp.toggle()
            } else {
                indexOfTheOneAndOnlyFaceUpCard = index
            }
        }
    }

    private var indexOfTheOneAndOnlyFaceUpCard: Int? {
        get { cards.indices.filter { cards[$0].isFaceUp }.only }
        set { cards.indices.forEach { cards[$0].isFaceUp = ($0 == newValue) } }
    }

    init(numberOfPairsOfCards: Int, contentFactory: (Int) -> CardContent) {
        cards = []
        numberOfPairs = numberOfPairsOfCards
        for index in 0..<numberOfPairsOfCards {
            let content = contentFactory(index)
            cards.append(Card(content: content, id: index*2))
            cards.append(Card(content: content, id: index*2+1))
        }
        cards.shuffle()
    }
}

extension Array {
    var only: Element? { count == 1 ? first : nil }
}
