// Lab# 3 – Partner 18 (solo)
// Group # Partner 18
// Student: Mohammad Reza Zarei
// Date: 2025-11-02
// File: FlowerCard.swift

import SwiftUI


struct FlowerCard: View {
    var card: MemoryGame<String>.Card

    @ViewBuilder
    private func frontView() -> some View {
        // Try to render as an asset image first; if not found, fall back to text
        if UIImage(named: card.content) != nil {
            Image(card.content)
                .resizable()
                .scaledToFit()
                .padding(10)
        } else {
            Text(card.content)
                .font(.system(size: 42))
                .minimumScaleFactor(0.5)
        }
    }

    var body: some View {
        ZStack {
            let shape = RoundedRectangle(cornerRadius: 14)
            if card.isFaceUp || card.isMatched {
                shape.fill(.white)
                shape.strokeBorder(.black.opacity(0.1))
                frontView()
            } else {
                shape.fill(Color.blue) // blue back
                shape.strokeBorder(.black.opacity(0.1))
                Text("?").font(.system(size: 36, weight: .bold)).foregroundColor(.white.opacity(0.9))
            }
        }
        .frame(height: 110)
        .rotation3DEffect(.degrees((card.isFaceUp || card.isMatched) ? 180 : 0), axis: (x: 0, y: 1, z: 0))
        .animation(.easeInOut(duration: 0.35), value: card.isFaceUp || card.isMatched)
        .opacity(card.isMatched ? 0.35 : 1)
        .padding(4)
    }
}


#Preview {
    FlowerCard(card: .init(content: "🌸", isFaceUp: true, isMatched: false, id: 0)).padding()
}
