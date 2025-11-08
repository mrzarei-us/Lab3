// Lab# 3 – Partner 18 (solo)
// Group # Partner 18
// Student: Mohammad Reza Zarei
// Date: 2025-11-02
// File: GameApp.swift

import SwiftUI

@main
struct GameApp: App {
    @StateObject private var viewModel = GameViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: viewModel)
        }
    }
}
