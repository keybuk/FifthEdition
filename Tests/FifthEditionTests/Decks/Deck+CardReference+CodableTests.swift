//
//  Deck+CardReference+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeckCardReferenceCodableTests {
    @Test
    func `Single card`() throws {
        try testCodable(
            json: "\"Fool|Deck of Many Things|DMG\"",
            value: "Fool|Deck of Many Things|DMG" as Deck.CardReference,
        )
    }

    @Test
    func `Card with count`() throws {
        try testCodable(
            json: """
            {
                "uid": "Potion of Healing|Magic Item Cards|DIP",
                "count": 6
            }
            """,
            value: Deck.CardReference("Potion of Healing|Magic Item Cards|DIP", count: 6),
        )
    }

    @Test
    func `Card that is replaced`() throws {
        try testCodable(
            json: """
            {
                "uid": "Sun|Deck of Many Things|DMG",
                "replacement": true
            }
            """,
            value: Deck.CardReference("Sun|Deck of Many Things|DMG", isReplaced: true),
        )
    }

    @Test
    func `Card without a source encodes with one`() throws {
        try testCodable(
            json: "\"Fool|Deck of Many Things\"",
            value: "Fool|Deck of Many Things|DMG" as Deck.CardReference,
            encodedJson: "\"Fool|Deck of Many Things|DMG\"",
        )
    }

    @Test(arguments: [#""""#, #"{"uid": "|Tarot Deck|TD", "count": 2}"#, #"{"count": 2}"#])
    func `Card that isn't valid throws`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Deck.CardReference.self, from: Data(json.utf8))
        }
    }
}
