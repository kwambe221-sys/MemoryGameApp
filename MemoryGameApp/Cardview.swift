//
//  Cardview.swift
//  MemoryGameApp
//
//  Created by Boateng, Kwame on 3/6/26.
//
import SwiftUI

struct CardView: View {

    @ObservedObject var viewModel: CardGameViewModel
    let card: Card
    @State private var dragAmount: CGSize = .zero

    // MARK: - Body
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                cardBack
                cardFront
            }
            // 3D flip animation: front is 0°, back is 180°
            .rotation3DEffect(
                .degrees(card.isFaceUp ? 0 : 180),
                axis: (x: 0, y: 1, z: 0)
            )
            // Semi-transparent when matched
            .opacity(card.isMatched ? 0.5 : 1.0)
            // Drag offset
            .offset(dragAmount)
            // Drag gesture — snaps back on release
            .gesture(
                DragGesture()
                    .onChanged { value in
                        dragAmount = value.translation
                    }
                    .onEnded { _ in
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                            dragAmount = .zero
                        }
                    }
            )
            // Double-tap to flip
            .gesture(
                TapGesture(count: 2)
                    .onEnded {
                        withAnimation(.easeInOut(duration: 0.4)) {
                            viewModel.selectCard(card)
                        }
                    }
            )
            // Rotation gesture for extra interactivity
            .frame(width: geometry.size.width, height: geometry.size.height)
        }
    }

    // MARK: - Card Front
    private var cardFront: some View {
        RoundedRectangle(cornerRadius: 12, style: .continuous)
            .fill(Color.white)
            .overlay(
                Text(card.content)
                    .font(.largeTitle)
            )
            .shadow(color: .black.opacity(0.15), radius: 4, x: 2, y: 2)
            .opacity(card.isFaceUp ? 1.0 : 0.0)
    }

    // MARK: - Card Back
    private var cardBack: some View {
        RoundedRectangle(cornerRadius: 12, style: .continuous)
            .fill(Color.blue)
            .overlay(StripedPattern())
            .shadow(color: .black.opacity(0.2), radius: 4, x: 2, y: 2)
            // rotation trick: when face up the back would appear mirrored,
            // so we counter-rotate it to keep it invisible during the flip
            .rotation3DEffect(
                .degrees(card.isFaceUp ? 180 : 0),
                axis: (x: 0, y: 1, z: 0)
            )
            .opacity(card.isFaceUp ? 0.0 : 1.0)
    }
}

// MARK: - Striped Pattern (Card Back Decoration)
struct StripedPattern: View {

    var body: some View {
        GeometryReader { geo in
            let stripeWidth: CGFloat = 6
            let gap: CGFloat = 8
            let total = stripeWidth + gap
            let count = Int(geo.size.width / total) + 2

            ZStack {
                ForEach(0..<count, id: \.self) { i in
                    Rectangle()
                        .fill(Color.white.opacity(0.2))
                        .frame(width: stripeWidth, height: geo.size.height * 2)
                        .rotationEffect(.degrees(45))
                        .offset(x: CGFloat(i) * total - geo.size.width * 0.5)
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
            .clipped()
        }
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}
