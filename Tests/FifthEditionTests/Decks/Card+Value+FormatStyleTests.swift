//
//  Card+Value+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CardValueFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (Card.Value(0, name: "Nought"), "Nought"),
        (Card.Value(1, name: "ace"), "Ace"),
        (Card.Value(4), "Four"),
        (Card.Value(21), "Twenty-One"),
    ])
    func `cardValue formats value`(value: Card.Value, expected: String) {
        let formatter: Card.Value.FormatStyle = .cardValue.locale(Self.locale)
        let formatted = formatter.format(value)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(value)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.cardValue == value)
    }

    @Test
    func `Number is in English whatever the locale`() {
        let formatted = Card.Value(4).formatted(.cardValue.locale(Locale(identifier: "de_DE")))
        #expect(formatted == "Four")
    }
}
