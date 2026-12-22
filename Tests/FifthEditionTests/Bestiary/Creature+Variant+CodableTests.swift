//
//  Creature+Variant+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureVariantCodableTests {
    @Test
    func `Variant with a version`() throws {
        try testCodable(
            json: """
            {
                "type": "variant",
                "name": "Yugoloth Summoning",
                "entries": ["Some yugoloths can summon other yugoloths."],
                "_version": {"name": "Arcanaloth (Summoner)", "addHeadersAs": "action"}
            }
            """,
            value: Creature.Variant(
                .variant(Entry.Entries(name: "Yugoloth Summoning",
                                       entries: ["Some yugoloths can summon other yugoloths."])),
                version: Creature.Variant.Version(name: "Arcanaloth (Summoner)", adds: .namedEntries(to: .action)),
            ),
        )
    }

    @Test
    func `Inset variant with a token`() throws {
        try testCodable(
            json: """
            {
                "type": "inset",
                "name": "Acererak and His Disciples",
                "entries": ["The transformation into a demilich isn't a bitter end."],
                "token": {"name": "Acererak", "source": "MM", "page": 49}
            }
            """,
            value: Creature.Variant(
                .inset(Entry.Entries(name: "Acererak and His Disciples",
                                     entries: ["The transformation into a demilich isn't a bitter end."])),
                token: CreatureToken(name: "Acererak", source: "MM", page: 49),
            ),
        )
    }

    @Test
    func `Version that adds the whole variant`() throws {
        try testCodable(
            json: """
            {"addAs": "bonus", "source": "MPMM"}
            """,
            value: Creature.Variant.Version(source: "MPMM", adds: .variant(to: .bonus)),
        )
    }

    @Test
    func `Variant of another entry type throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Creature.Variant.self, from: Data("""
            {"type": "entries", "name": "Yugoloth Summoning", "entries": []}
            """.utf8))
        }
    }
}
