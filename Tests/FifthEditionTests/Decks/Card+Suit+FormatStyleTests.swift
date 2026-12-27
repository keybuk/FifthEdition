//
//  Card+Suit+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CardSuitFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (Card.Suit.highDeck, "High Deck"),
        (.stars, "Stars"),
        (.init(rawValue: "SpideySense"), "SpideySense"),
    ])
    func `cardSuit formats suit`(suit: Card.Suit, expected: String) {
        let formatter: Card.Suit.FormatStyle = .cardSuit.locale(Self.locale)
        let formatted = formatter.format(suit)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(suit)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.cardSuit == suit)
    }
}
