//
//  Homebrew+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct HomebrewDecodingConfigurationTests {
    /// Creature that a copy needs.
    static let goblin = Creature(name: "Goblin", source: "MM", passivePerception: .passive(9))

    /// Spell that a copy needs.
    static let fireball = Spell(
        name: "Fireball",
        source: "PHB",
        level: 3,
        school: .evocation,
        castingTime: [ActivationTime(.action, number: 1)],
        range: EffectRange(.point, distance: .feet(150)),
        duration: [EffectDuration(.instant)],
        entries: ["Everything explodes."],
    )

    /// Homebrew with a copy of each of them.
    static let data = Data(#"""
    {
        "_meta": {
            "sources": [{"json": "HB", "abbreviation": "HB", "full": "Homebrew", "version": "1.0"}],
            "dateAdded": 1763070112,
            "dateLastModified": 1773323977,
            "edition": "one"
        },
        "monster": [
            {"name": "Bigger Goblin", "source": "HB", "_copy": {"name": "Goblin", "source": "MM"}},
            {"name": "Biggest Goblin", "source": "HB", "_copy": {"name": "Bigger Goblin", "source": "HB"}}
        ],
        "spell": [
            {"name": "Bigger Fireball", "source": "HB", "level": 9, "_copy": {"name": "Fireball", "source": "PHB"}}
        ]
    }
    """#.utf8)

    @Test
    func `Copies of content in other files are left out`() throws {
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: Self.data)
        #expect(homebrew.creatures == [])
        #expect(homebrew.spells == [])
    }

    @Test
    func `Missing parents are listed by kind`() {
        #expect(throws: UnresolvedCopiesError([.creature: ["Goblin|MM"], .spell: ["Fireball|PHB"]])) {
            try JSONDecoder().decode(
                Homebrew.self,
                from: Self.data,
                configuration: Homebrew.DecodingConfiguration(),
            )
        }
    }

    @Test
    func `Copies are resolved with parents from other files`() throws {
        let homebrew = try JSONDecoder().decode(
            Homebrew.self,
            from: Self.data,
            configuration: Homebrew.DecodingConfiguration(
                creatures: CopyDecodingConfiguration([Self.goblin.uid: Self.goblin]),
                spells: CopyDecodingConfiguration([Self.fireball.uid: Self.fireball]),
            ),
        )
        #expect(homebrew.creatures.map(\.name) == ["Bigger Goblin", "Biggest Goblin"])
        #expect(homebrew.creatures.map(\.passivePerception) == [.passive(9), .passive(9)])
        #expect(homebrew.spells.map(\.level) == [9])
        #expect(homebrew.spells.map(\.entries) == [Self.fireball.entries])
    }
}
