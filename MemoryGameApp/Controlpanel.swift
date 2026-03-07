//
//  Controlpanel.swift
//  MemoryGameApp
//
//  Created by Boateng, Kwame on 3/6/26.
//

import SwiftUI

struct ControlPanel: View {

    @ObservedObject var gameViewModel: CardGameViewModel

    var body: some View {
        VStack(spacing: 10) {

            // MARK: Score & Moves
            HStack {
                Text("Score: \(gameViewModel.score)")
                    .font(.headline)
                    .foregroundColor(.primary)
                Spacer()
                Text("Moves: \(gameViewModel.moves)")
                    .font(.headline)
                    .foregroundColor(.primary)
            }

            // MARK: Control Buttons
            HStack(spacing: 20) {
                Button {
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                        gameViewModel.startNewGame()
                    }
                } label: {
                    Label("New Game", systemImage: "arrow.clockwise.circle.fill")
                        .font(.subheadline.bold())
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }

                Button {
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                        gameViewModel.shuffleCards()
                    }
                } label: {
                    Label("Shuffle", systemImage: "shuffle.circle.fill")
                        .font(.subheadline.bold())
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(Color.indigo)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }

            // MARK: Game Over
            if gameViewModel.gameOver {
                Text("🎉 Game Over!")
                    .font(.title.bold())
                    .foregroundColor(.green)
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: .black.opacity(0.15), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }
}
