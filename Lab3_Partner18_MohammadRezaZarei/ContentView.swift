// Lab# 3 – Partner 18 (solo)
// Group # Partner 18
// Student: Mohammad Reza Zarei
// Date: 2025-11-02
// File: ContentView.swift

import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 80), spacing: 12)], spacing: 12) {
                    ForEach(viewModel.cards) { card in
                        FlowerCard(card: card)
                            .onTapGesture {
                                withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                                    viewModel.choose(card)
                                }
                            }
                    }
                }
                .padding(.horizontal)

                HStack(spacing: 16) {
                    Button {
                        withAnimation(.easeInOut(duration: 0.4)) {
                            viewModel.shuffle()
                        }
                    } label: {
                        Label("Shuffle", systemImage: "shuffle")
                    }
                    Button {
                        withAnimation(.easeInOut) {
                            viewModel.restart()
                        }
                    } label: {
                        Label("Restart", systemImage: "arrow.counterclockwise")
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .navigationTitle("Memory Game – Flowers")
        }
    }
}

#Preview {
    ContentView(viewModel: GameViewModel())
}


