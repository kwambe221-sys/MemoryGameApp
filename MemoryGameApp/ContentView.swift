//
//  ContentView.swift
//  MemoryGameApp
//
//  Created by Boateng, Kwame on 3/6/26.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var gameViewModel = CardGameViewModel()

    // Detect orientation via size class / GeometryReader
    @State private var isLandscape: Bool = false

    var body: some View {
        GeometryReader { geo in
            ZStack {
                // MARK: Background
                Color(red: 0.68, green: 0.85, blue: 0.90)
                    .ignoresSafeArea()

                // MARK: Adaptive Layout
                if isLandscape {
                    HStack(spacing: 0) {
                        cardGrid(screenSize: geo.size, isLandscape: true)
                        ControlPanel(gameViewModel: gameViewModel)
                            .frame(width: geo.size.width * 0.30)
                            .padding(.vertical)
                    }
                } else {
                    VStack(spacing: 0) {
                        cardGrid(screenSize: geo.size, isLandscape: false)
                        ControlPanel(gameViewModel: gameViewModel)
                            .padding(.vertical, 8)
                    }
                }
            }
            // Watch for size changes to detect orientation
            .onChange(of: geo.size) { newSize in
                withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
                    isLandscape = newSize.width > newSize.height
                }
            }
            .onAppear {
                isLandscape = geo.size.width > geo.size.height
            }
        }
    }

    // MARK: - Card Grid
    @ViewBuilder
    private func cardGrid(screenSize: CGSize, isLandscape: Bool) -> some View {
        let minCardWidth: CGFloat = isLandscape ? 100 : 80
        let columns = [GridItem(.adaptive(minimum: minCardWidth), spacing: 8)]

        ScrollView {
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(gameViewModel.cards) { card in
                    CardView(viewModel: gameViewModel, card: card)
                        .aspectRatio(2/3, contentMode: .fit)
                        .padding(4)
                }
            }
            .padding()
        }
    }
}

// MARK: - Preview
#Preview {
    ContentView()
}
