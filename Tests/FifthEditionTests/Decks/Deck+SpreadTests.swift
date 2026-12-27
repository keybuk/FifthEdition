//
//  Deck+SpreadTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct DeckSpreadSectionTests {
    static let section = Deck.Spread.Section(
        "Fortunes of Ravenloft",
        id: "CoS",
        chapter: 2,
        section: "Tarokka Reading",
    )

    @Test(arguments: [
        ("Fortunes of Ravenloft|CoS|2|Tarokka Reading", section),
        ("Fortunes of Ravenloft|CoS|2", Deck.Spread.Section("Fortunes of Ravenloft", id: "CoS", chapter: 2)),
        ("Curse of Strahd|CoS", Deck.Spread.Section("Curse of Strahd", id: "CoS")),
        ("Treasure|CoS||Treasure|1", Deck.Spread.Section("Treasure", id: "CoS", section: "Treasure", index: 1)),
    ])
    func `init(string:) parses section`(string: String, expected: Deck.Spread.Section) {
        #expect(Deck.Spread.Section(string: string) == expected)
        #expect(expected.string == string)
    }

    @Test(arguments: [
        "",
        "Fortunes",
        "|CoS|2",
        "Fortunes||2",
        "Fortunes|CoS|two",
        "Fortunes|CoS|2|Tarokka Reading|one",
        "Fortunes|CoS|2|Tarokka Reading|1|more",
    ])
    func `init(string:) returns nil when it isn't valid`(string: String) {
        #expect(Deck.Spread.Section(string: string) == nil)
    }

    @Test
    func `Section from string literal`() {
        #expect("Fortunes of Ravenloft|CoS|2|Tarokka Reading" as Deck.Spread.Section == Self.section)
    }
}
