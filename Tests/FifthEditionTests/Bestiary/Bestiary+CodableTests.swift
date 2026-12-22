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
    ///   - configuration: Configuration to decode with, or `nil` to decode without one.
    /// - Returns: The decoded bestiary.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String, configuration: Bestiary.DecodingConfiguration? = nil) throws -> Bestiary {
        if let configuration {
            try JSONDecoder().decode(Bestiary.self, from: Data(json.utf8), configuration: configuration)
        } else {
            try JSONDecoder().decode(Bestiary.self, from: Data(json.utf8))
        }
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
        #expect(bestiary.creature.map(\.name) == ["Goblin Boss", "Goblin"])
        #expect(bestiary.creature[0].abilities[.strength] == 8)
        #expect(bestiary.creature[0].copyOf == UID("Goblin", source: "MM"))
    }

    @Test
    func `Copy of a creature in another bestiary is left out`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [
                {"name": "Goblin Boss", "source": "XMM", "_copy": {"name": "Goblin", "source": "MM"}},
                {"name": "Goblin Chief", "source": "XMM", "_copy": {"name": "Goblin Boss", "source": "XMM"}},
                {"name": "Bugbear", "source": "XMM"}
            ]
        }
        """)
        #expect(bestiary.creature.map(\.name) == ["Bugbear"])
    }

    @Test
    func `Copy of a missing creature throws with the configuration`() throws {
        let error = try #require(throws: Bestiary.UnresolvedCopiesError.self) {
            try Self.decode("""
            {
                "_meta": {"dependencies": {"monster": ["MM"]}},
                "monster": [
                    {"name": "Goblin Boss", "source": "XMM", "_copy": {"name": "Goblin", "source": "MM"}},
                    {"name": "Hobgoblin Boss", "source": "XMM", "_copy": {"name": "Hobgoblin", "source": "MM"}},
                    {"name": "Goblin Chief", "source": "XMM", "_copy": {"name": "Goblin Boss", "source": "XMM"}}
                ]
            }
            """, configuration: Bestiary.DecodingConfiguration())
        }
        #expect(error.meta?.dependencies[.monster] == ["MM"])
        #expect(error.creatures == [UID("Goblin", source: "MM"), UID("Hobgoblin", source: "MM")])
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
        """, configuration: Bestiary.DecodingConfiguration(creatures: [Self.goblin.uid: Self.goblin]))
        #expect(bestiary.creature.map(\.name) == ["Goblin Boss", "Goblin Chief"])
        #expect(bestiary.creature.map { $0.abilities[.strength] } == [8, 8])
    }

    @Test
    func `Copy that applies a template is left out`() throws {
        let bestiary = try Self.decode("""
        {
            "monster": [
                {"name": "Goblin", "source": "MM", "str": 8},
                {
                    "name": "Goblin Zombie",
                    "source": "HB",
                    "_copy": {"name": "Goblin", "source": "MM", "_templates": [{"name": "Zombie", "source": "HB"}]}
                },
                {"name": "Goblin Zombie Boss", "source": "HB", "_copy": {"name": "Goblin Zombie", "source": "HB"}}
            ]
        }
        """)
        #expect(bestiary.creature.map(\.name) == ["Goblin"])
    }

    @Test
    func `Copy of a missing template throws with the configuration`() throws {
        let error = try #require(throws: Bestiary.UnresolvedCopiesError.self) {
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
            """, configuration: Bestiary.DecodingConfiguration())
        }
        #expect(error.creatures == [])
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
        """, configuration: Bestiary.DecodingConfiguration(templates: [Self.zombie.uid: Self.zombie]))
        #expect(bestiary.creature.map(\.name) == ["Goblin", "Goblin Zombie"])
        #expect(bestiary.creature[1].type == [.undead])
        #expect(bestiary.creature[1].abilities[.strength] == 8)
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
