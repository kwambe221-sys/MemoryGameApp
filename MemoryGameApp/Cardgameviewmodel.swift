//
//  Cardgameviewmodel.swift
//  MemoryGameApp
//
//  Created by Boateng, Kwame on 3/6/26.
//

import Foundation
import SwiftUI
internal import Combine

class CardGameViewModel: ObservableObject {

    // MARK: - Published Game State
    @Published var cards: [Card] = []
    @Published var score: Int = 0
    @Published var moves: Int = 0
    @Published var gameOver: Bool = false

    private var firstSelectedCard: Card? = nil

    // MARK: - Emoji Content (constant pairs)
    private let emojis: [String] = [
        "🐶", "🐱", "🐭", "🐹", "🐰",
        "🦊", "🐻", "🐼", "🐨", "🐯"
    ]

    // MARK: - Init
    init() {
        startNewGame()
    }

    // MARK: - Start New Game
    func startNewGame() {
        score = 0
        moves = 0
        gameOver = false
        firstSelectedCard = nil

        // Create pairs
        var newCards: [Card] = []
        for emoji in emojis {
            newCards.append(Card(id: UUID(), isFaceUp: false, isMatched: false, content: emoji))
            newCards.append(Card(id: UUID(), isFaceUp: false, isMatched: false, content: emoji))
        }

        cards = newCards.shuffled()
        dealCards()
    }

    // MARK: - Shuffle Cards (keeps match state, reshuffles positions)
    func shuffleCards() {
        // Flip all unmatched cards face down first
        for i in cards.indices {
            if !cards[i].isMatched {
                cards[i].isFaceUp = false
            }
        }
        firstSelectedCard = nil
        cards.shuffle()
        dealCards()
    }

    // MARK: - Deal Cards with staggered animation
    func dealCards() {
        for index in cards.indices {
            let delay = Double(index) * 0.05
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                withAnimation(.spring()) {
                    self.cards[index].position = 0
                }
            }
        }
    }

    // MARK: - Select Card
    func selectCard(_ selectedCard: Card) {
        guard let cardIndex = cards.firstIndex(where: { $0.id == selectedCard.id }),
              !cards[cardIndex].isMatched,
              !cards[cardIndex].isFaceUp else { return }

        if let first = firstSelectedCard {
            // --- Second card selected ---
            moves += 1

            cards[cardIndex].isFaceUp = true

            if selectedCard.content == first.content {
                // Match!
                if let firstIndex = cards.firstIndex(where: { $0.id == first.id }) {
                    cards[firstIndex].isMatched = true
                }
                cards[cardIndex].isMatched = true
                score += 2

                if cards.allSatisfy({ $0.isMatched }) {
                    gameOver = true
                }
            } else {
                // No match — flip both back after a short delay
                if score > 0 { score -= 1 }

                let firstId = first.id
                let secondId = selectedCard.id

                DispatchQueue.main.asyncAfter(deadline: .now() + 0.9) {
                    withAnimation(.easeInOut) {
                        if let fi = self.cards.firstIndex(where: { $0.id == firstId }) {
                            self.cards[fi].isFaceUp = false
                        }
                        if let si = self.cards.firstIndex(where: { $0.id == secondId }) {
                            self.cards[si].isFaceUp = false
                        }
                    }
                }
            }

            firstSelectedCard = nil

        } else {
            // --- First card selected ---
            // Flip all unmatched, non-selected cards face down
            for i in cards.indices {
                if !cards[i].isMatched {
                    cards[i].isFaceUp = false
                }
            }
            cards[cardIndex].isFaceUp = true
            firstSelectedCard = cards[cardIndex]
        }
    }
}
