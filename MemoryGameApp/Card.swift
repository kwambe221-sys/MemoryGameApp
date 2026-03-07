//
//  Card.swift
//  MemoryGameApp
//
//  Created by Boateng, Kwame on 3/6/26.
//

import Foundation
import CoreGraphics

struct Card: Identifiable {
    let id: UUID
    var isFaceUp: Bool = false
    var isMatched: Bool = false
    let content: String       // emoji
    var position: CGFloat = 0
}
