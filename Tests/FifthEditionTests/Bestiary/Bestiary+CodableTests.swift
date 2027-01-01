//
//  Bestiary+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BestiaryCopyTests {
    static let goblin = Creature(name: "Goblin", source: "MM", abilities: [.strength: 8])

    static let zombie = CreatureTemplate(
        "Zombie",
        source: "HB",
        replacements: CreatureTemplate.Replacements(type: [.undead]),
    )

    /// Decodes a bestiary.
    /// - Parameters:
    ///   - json: Data of the bestiary.
    ///   - configuration: Configuration to decode with.
    /// - Returns: The decoded bestiary.
    /// - Throws: Any error from decoding.
    static func decode(
        _ json: String,
        configuration: Bestiary.DecodingConfiguration = Bestiary.emptyConfiguration(editions: [:]),
    ) throws -> Bestiary {
        try JSONDecoder().decode(Bestiary.self, from: Data(json.utf8), configuration: configuration)
    }

    @Test
    func `Copy of a later creature in the bestiary is resolved`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [
                {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}},
                {"name": "Goblin", "source": "MM", "str": 8}
            ]
        }
        """)
        #expect(bestiary.creatures.map(\.name) == ["Goblin Boss", "Goblin"])
        #expect(bestiary.creatures[0].abilities[.strength] == 8)
        #expect(bestiary.creatures[0].copyOf == UID("Goblin", source: "MM"))
    }

    @Test
    func `Copy of a missing creature throws`() throws {
        let error = try #require(throws: UnresolvedCopiesError.self) {
            try Self.decode("""
            {
                "monster": [
                    {"name": "Goblin Boss", "source": "XMM", "_copy": {"name": "Goblin", "source": "MM"}},
                    {"name": "Hobgoblin Boss", "source": "XMM", "_copy": {"name": "Hobgoblin", "source": "MM"}},
                    {"name": "Goblin Chief", "source": "XMM", "_copy": {"name": "Goblin Boss", "source": "XMM"}}
                ]
            }
            """)
        }
        #expect(error.parents == [.creature: [UID("Goblin", source: "MM"), UID("Hobgoblin", source: "MM")]])
    }

    @Test
    func `Copy of a creature in the configuration is resolved`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [
                {"name": "Goblin Boss", "source": "XMM", "_copy": {"name": "Goblin", "source": "MM"}},
                {"name": "Goblin Chief", "source": "XMM", "_copy": {"name": "Goblin Boss", "source": "XMM"}}
            ]
        }
        """, configuration: Bestiary.DecodingConfiguration(
            creatures: CopyDecodingConfiguration([Self.goblin.uid: Self.goblin], editions: [:]),
        ))
        #expect(bestiary.creatures.map(\.name) == ["Goblin Boss", "Goblin Chief"])
        #expect(bestiary.creatures.map { $0.abilities[.strength] } == [8, 8])
    }

    @Test
    func `Creatures and copies are given the edition of their source`() throws {
        var goblin = Self.goblin
        goblin.edition = .legacy
        let bestiary = try Self.decode("""
        {
            "monster": [
                {"name": "Froghemoth", "source": "VGM"},
                {"name": "Goblin Boss", "source": "XMM", "_copy": {"name": "Goblin", "source": "MM"}},
                {"name": "Goblin Chief", "source": "HB", "_copy": {"name": "Goblin", "source": "MM"}}
            ]
        }
        """, configuration: Bestiary.DecodingConfiguration(
            creatures: CopyDecodingConfiguration(
                [goblin.uid: goblin],
                editions: ["MM": .legacy, "VGM": .legacy, "XMM": .modern],
            ),
        ))
        #expect(bestiary.creatures.map(\._edition) == [.legacy, .modern, nil])
    }

    @Test
    func `Copy of a missing template throws`() throws {
        let error = try #require(throws: UnresolvedCopiesError.self) {
            try Self.decode("""
            {
                "monster": [
                    {"name": "Goblin", "source": "MM", "str": 8},
                    {
                        "name": "Goblin Zombie",
                        "source": "HB",
                        "_copy": {"name": "Goblin", "source": "MM", "_templates": [{"name": "Zombie", "source": "HB"}]}
                    }
                ]
            }
            """)
        }
        #expect(error.parents == [:])
        #expect(error.templates == [UID("Zombie", source: "HB")])
    }

    @Test
    func `Copy of a template in the configuration is resolved`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [
                {"name": "Goblin", "source": "MM", "type": "humanoid", "str": 8},
                {
                    "name": "Goblin Zombie",
                    "source": "HB",
                    "_copy": {"name": "Goblin", "source": "MM", "_templates": [{"name": "Zombie", "source": "HB"}]}
                }
            ]
        }
        """, configuration: Bestiary.DecodingConfiguration(
            creatures: CopyDecodingConfiguration(templates: [Self.zombie.uid: Self.zombie], editions: [:]),
        ))
        #expect(bestiary.creatures.map(\.name) == ["Goblin", "Goblin Zombie"])
        #expect(bestiary.creatures[1].type == [.undead])
        #expect(bestiary.creatures[1].abilities[.strength] == 8)
    }

    @Test
    func `Copies of creatures and fluff that are missing are listed by kind`() throws {
        let json = #"""
        {
            "monster": [
                {"name": "Goblin Boss", "source": "XMM", "_copy": {"name": "Goblin", "source": "MM"}}
            ],
            "monsterFluff": [
                {"name": "Goblin Boss", "source": "XMM", "_copy": {"name": "Goblin", "source": "MM"}}
            ]
        }
        """#
        #expect(throws: UnresolvedCopiesError([.creature: ["Goblin|MM"], .creatureFluff: ["Goblin|MM"]])) {
            try Self.decode(json)
        }

        var configuration = Bestiary.emptyConfiguration(editions: [:])
        Bestiary(
            [Self.goblin],
            fluff: [Fluff(name: "Goblin", source: "MM", entries: ["Goblins are small."])],
        ).addParents(to: &configuration)
        let bestiary = try Self.decode(json, configuration: configuration)
        #expect(bestiary.creatures.map { $0.abilities[.strength] } == [8])
        #expect(bestiary.fluff == [
            Fluff(name: "Goblin Boss", source: "XMM", copyOf: "Goblin|MM", entries: ["Goblins are small."]),
        ])
    }

    @Test
    func `Copy that leads back to itself throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {
                "monster": [
                    {"name": "Goblin", "source": "MM", "_copy": {"name": "Goblin Boss", "source": "MM"}},
                    {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}}
                ]
            }
            """)
        }
    }
}
