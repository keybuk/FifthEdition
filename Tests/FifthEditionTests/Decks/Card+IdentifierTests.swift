//
//  Card+IdentifierTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CardIdentifierTests {
    @Test
    func `Identifier decodes from an object holding name, set, and source`() throws {
        let json = #"{"name": "Sun", "set": "Deck of Many Things", "source": "DMG"}"#
        let identifier = try JSONDecoder().decode(Card.Identifier.self, from: Data(json.utf8))
        #expect(identifier == Card.Identifier("Sun", set: "Deck of Many Things", source: "DMG"))
    }

    @Test(arguments: [
        ("Sun|Tarot Deck|TD", Card.Identifier("Sun", set: "Tarot Deck", source: "TD")),
        ("Sun|Deck of Many Things", Card.Identifier("Sun", set: "Deck of Many Things", source: "DMG")),
        ("Sun||TD", Card.Identifier("Sun", set: "none", source: "TD")),
        ("Sun", Card.Identifier("Sun", set: "none", source: "DMG")),
    ])
    func `init(string:) parses identifier`(string: String, expected: Card.Identifier) {
        #expect(Card.Identifier(string: string) == expected)
    }

    @Test(arguments: ["", "|Tarot Deck|TD", "Sun|Tarot Deck|TD|Sun"])
    func `init(string:) returns nil when it isn't valid`(string: String) {
        #expect(Card.Identifier(string: string) == nil)
    }

    @Test
    func `string returns identifier`() {
        #expect(Card.Identifier("Sun", set: "Tarot Deck", source: "TD").string == "Sun|Tarot Deck|TD")
    }

    @Test
    func `uid returns name and source`() {
        #expect(Card.Identifier("Sun", set: "Tarot Deck", source: "TD").uid == UID("Sun", source: "TD"))
    }

    @Test
    func `Identifier from string literal`() {
        #expect("Sun|Tarot Deck|TD" as Card.Identifier == Card.Identifier("Sun", set: "Tarot Deck", source: "TD"))
    }

    @Test
    func `Case is not significant`() {
        let identifiers: Set<Card.Identifier> = ["Sun|Tarot Deck|TD", "sun|tarot deck|td"]
        #expect(identifiers.count == 1)
    }

    @Test
    func `Cards that share a name have identifiers of their own`() {
        let condition = Card(name: "Prone", source: "ESK", set: "Condition Cards")
        let combat = Card(name: "Prone", source: "ESK", set: "Combat Step by Step Cards")
        #expect(condition.uid == combat.uid)
        #expect(condition.identifier != combat.identifier)
    }
}
