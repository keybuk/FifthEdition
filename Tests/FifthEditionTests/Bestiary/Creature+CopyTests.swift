//
//  Creature+CopyTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureCopyTests {
    static let goblin = Creature(name: "Goblin",
                                 source: "MM",
                                 page: 166,
                                 size: [.small],
                                 type: [.humanoid],
                                 abilities: [.strength: 8],
                                 habitat: [.forest],
                                 hasToken: true)

    @Test
    func `copy(name:source:preserving:) keeps the stat block`() {
        let copy = Self.goblin.copy(name: "Goblin Archer", source: "HB")
        #expect(copy.name == "Goblin Archer")
        #expect(copy.source == "HB")
        #expect(copy.copyOf == UID("Goblin", source: "MM"))
        #expect(copy.size == Self.goblin.size)
        #expect(copy.abilities == Self.goblin.abilities)
    }

    @Test
    func `copy(name:source:preserving:) leaves out preservable properties`() {
        let copy = Self.goblin.copy(name: "Goblin Archer", source: "HB")
        #expect(copy.page == nil)
        #expect(copy.habitat == [])
        #expect(copy.hasToken == false)
    }

    @Test
    func `copy(name:source:preserving:) keeps the properties it preserves`() {
        let copy = Self.goblin.copy(name: "Goblin Archer", source: "HB", preserving: [.page, .habitat])
        #expect(copy.page == 166)
        #expect(copy.habitat == [.forest])
        #expect(copy.hasToken == false)
    }
}

struct CreatureCopyDecodingTests {
    static let parent = """
    {
        "name": "Goblin",
        "source": "MM",
        "page": 166,
        "size": ["S"],
        "sizeNote": "or Tiny",
        "type": {"type": "humanoid", "tags": ["goblinoid"]},
        "level": 3,
        "alignment": ["N", "E"],
        "alignmentPrefix": "typically ",
        "str": 8,
        "dex": 14,
        "languages": ["Common", "Goblin"],
        "cr": "1/4",
        "pbNote": "+3",
        "trait": [{"name": "Nimble Escape", "entries": ["The goblin can take the Disengage action."]}],
        "hasToken": true,
        "hasFluff": true
    }
    """

    /// Decodes a copy of ``parent``.
    /// - Parameter json: Data of the copy.
    /// - Returns: The decoded copy.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String) throws -> Creature {
        let parent = try JSONDecoder().decode(Creature.self, from: Data(Self.parent.utf8))
        return try JSONDecoder().decode(Creature.self,
                                        from: Data(json.utf8),
                                        configuration: Creature.DecodingConfiguration(parent: parent))
    }

    @Test
    func `Copy takes the keys it leaves out from its parent`() throws {
        let creature = try Self.decode("""
        {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}, "str": 10}
        """)
        #expect(creature.name == "Goblin Boss")
        #expect(creature.copyOf == UID("Goblin", source: "MM"))
        #expect(creature.abilities[.strength] == 10)
        #expect(creature.abilities[.dexterity] == 14)
        #expect(creature.trait.map(\.name) == ["Nimble Escape"])
        #expect(creature.size.sizes == [.small])
    }

    @Test
    func `Copy clears a key stated as null`() throws {
        let creature = try Self.decode("""
        {"name": "Goblin Mute", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}, "languages": null}
        """)
        #expect(creature.languages == [])
        #expect(creature.trait.map(\.name) == ["Nimble Escape"])
    }

    @Test
    func `Copy leaves out publication keys`() throws {
        let creature = try Self.decode("""
        {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}}
        """)
        #expect(creature.page == nil)
        #expect(creature.hasToken == false)
        #expect(creature.hasFluff == false)
    }

    @Test
    func `Copy takes the publication keys that it preserves`() throws {
        let creature = try Self.decode("""
        {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM", "_preserve": {"page": true}}}
        """)
        #expect(creature.page == 166)
        #expect(creature.hasToken == false)
    }

    @Test
    func `Copy takes every key when it preserves all`() throws {
        let creature = try Self.decode("""
        {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM", "_preserve": {"*": true}}}
        """)
        #expect(creature.page == 166)
        #expect(creature.hasToken == true)
        #expect(creature.hasFluff == true)
    }

    @Test
    func `Copy takes the parts of a size it leaves out`() throws {
        let creature = try Self.decode("""
        {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}, "sizeNote": "or Medium"}
        """)
        #expect(creature.size.sizes == [.small])
        #expect(creature.size.note == "or Medium")
    }

    @Test
    func `Copy takes the parts of a type it leaves out`() throws {
        let creature = try Self.decode("""
        {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}, "level": 5}
        """)
        #expect(creature.type.types == [.humanoid])
        #expect(creature.type.tags == ["goblinoid"])
        #expect(creature.sidekick?.level == 5)
    }

    @Test
    func `Copy takes the parts of an alignment it leaves out`() throws {
        let creature = try Self.decode("""
        {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}, "alignment": ["C", "E"]}
        """)
        #expect(creature.alignment == Creature.Alignments(.chaoticEvil, prefix: "typically "))
    }

    @Test
    func `Copy takes the parts of a challenge it leaves out`() throws {
        let challenge = try Self.decode("""
        {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}, "cr": "1"}
        """).challenge
        #expect(challenge?.encounter?.challengeRating == .cr(1))
        #expect(challenge?.proficiencyBonus == .bonus(3))

        let proficiencyBonus = try Self.decode("""
        {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}, "pbNote": "+4"}
        """).challenge
        #expect(proficiencyBonus?.encounter?.challengeRating == .cr(0.25))
        #expect(proficiencyBonus?.proficiencyBonus == .bonus(4))
    }

    @Test
    func `Copy makes its changes`() throws {
        let creature = try Self.decode("""
        {
            "name": "Goblin Archer",
            "source": "MM",
            "_copy": {
                "name": "Goblin",
                "source": "MM",
                "_mod": {
                    "languages": {"mode": "appendArr", "items": "Sylvan"},
                    "trait": {"mode": "appendArr", "items": {"name": "<$name$> Shot", "entries": ["Aim."]}}
                }
            }
        }
        """)
        #expect(creature.languages.strings == ["Common", "Goblin", "Sylvan"])
        #expect(creature.trait.map(\.name) == ["Nimble Escape", "Goblin Archer Shot"])
    }

    @Test
    func `Copy that can't make a change throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {
                "name": "Goblin Archer",
                "source": "MM",
                "_copy": {"name": "Goblin", "source": "MM", "_mod": {"trait": {"mode": "removeArr", "names": "Bite"}}}
            }
            """)
        }
    }

    @Test
    func `Copy of another creature throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {"name": "Hobgoblin Boss", "source": "MM", "_copy": {"name": "Hobgoblin", "source": "MM"}}
            """)
        }
    }

    @Test
    func `Copy without a parent throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Creature.self,
                from: Data("""
                {"name": "Goblin Boss", "source": "MM", "_copy": {"name": "Goblin", "source": "MM"}}
                """.utf8),
                configuration: Creature.DecodingConfiguration(),
            )
        }
    }

    @Test
    func `Creature that is not a copy ignores the parent`() throws {
        let creature = try Self.decode("""
        {"name": "Bugbear", "source": "MM"}
        """)
        #expect(creature.copyOf == nil)
        #expect(creature.abilities.isEmpty)
    }
}
