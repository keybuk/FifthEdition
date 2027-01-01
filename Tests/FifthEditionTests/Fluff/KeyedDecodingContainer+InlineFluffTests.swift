//
//  KeyedDecodingContainer+InlineFluffTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerInlineFluffTests {
    /// Container of creatures that may hold their own fluff.
    struct Creatures: DecodableWithConfiguration {
        enum CodingKeys: String, CodingKey {
            case creatures = "monster"
            case fluff = "monsterFluff"
        }

        var creatures: [Creature]
        var fluff: [Fluff<Creature>]
        var unresolved = UnresolvedCopiesError()

        init(from decoder: any Decoder, configuration: Bestiary.DecodingConfiguration) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            creatures = try container.decodeCreatures(
                forKey: .creatures,
                configuration: configuration.creatures,
            ).creatures
            fluff = try container.decodeCopies(
                Fluff<Creature>.self,
                forKey: .fluff,
                configuration: configuration.fluff,
            )
            try container.decodeInlineFluff(
                forKey: .creatures,
                contents: &creatures,
                fluff: &fluff,
                configuration: configuration.fluff,
                unresolved: &unresolved,
            )
        }
    }

    /// Fluff that others refer to.
    static let goblinFluff = Fluff<Creature>(
        name: "Goblin",
        source: "MM",
        entries: ["Goblins are small."],
        images: [Entry.Image(href: .path("goblin.webp"))],
    )

    /// Decodes creatures.
    /// - Parameters:
    ///   - json: Data of the creatures.
    ///   - fluff: Fluff from other files.
    /// - Returns: The decoded creatures and fluff.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String, fluff: [Fluff<Creature>] = []) throws -> Creatures {
        var configuration = Bestiary.emptyConfiguration(editions: [:])
        Bestiary(fluff: fluff).addParents(to: &configuration)
        return try JSONDecoder().decode(Creatures.self, from: Data(json.utf8), configuration: configuration)
    }

    @Test
    func `Fluff that a creature holds has the identity of the creature`() throws {
        let container = try Self.decode(#"""
        {
            "monster": [
                {"name": "Goblin Boss", "source": "HB", "fluff": {"name": "Boss", "entries": ["It is in charge."]}},
                {"name": "Goblin", "source": "HB"}
            ]
        }
        """#)
        #expect(container.fluff == [Fluff(name: "Goblin Boss", source: "HB", entries: ["It is in charge."])])
        #expect(container.creatures.map(\.hasFluff) == [true, false])
        #expect(container.creatures.map(\.hasFluffImages) == [false, false])
    }

    @Test
    func `Fluff that holds nothing is left out`() throws {
        let container = try Self.decode(#"""
        {
            "monster": [
                {"name": "Goblin", "source": "HB", "fluff": {}}
            ]
        }
        """#)
        #expect(container.fluff == [])
        #expect(container.creatures.map(\.hasFluff) == [false])
    }

    @Test
    func `Replacement is used only for what it has`() throws {
        let container = try Self.decode(#"""
        {
            "monster": [
                {
                    "name": "Goblin Boss",
                    "source": "HB",
                    "fluff": {
                        "entries": ["It is in charge."],
                        "_monsterFluff": {"name": "Goblin", "source": "HB"}
                    }
                }
            ],
            "monsterFluff": [
                {
                    "name": "Goblin",
                    "source": "HB",
                    "images": [{"type": "image", "href": {"type": "internal", "path": "goblin.webp"}}]
                }
            ]
        }
        """#)
        #expect(container.fluff.last == Fluff(
            name: "Goblin Boss",
            source: "HB",
            copyOf: "Goblin|HB",
            entries: ["It is in charge."],
            images: Self.goblinFluff.images,
        ))
        #expect(container.creatures.map(\.hasFluffImages) == [true])
    }

    @Test
    func `Addition follows the fluff that the creature holds`() throws {
        let container = try Self.decode(#"""
        {
            "monster": [
                {
                    "name": "Goblin Boss",
                    "source": "HB",
                    "fluff": {
                        "entries": ["It is in charge."],
                        "_appendMonsterFluff": {"name": "Goblin", "source": "MM"}
                    }
                }
            ]
        }
        """#, fluff: [Self.goblinFluff])
        #expect(container.fluff == [
            Fluff(
                name: "Goblin Boss",
                source: "HB",
                entries: ["It is in charge.", "Goblins are small."],
                images: Self.goblinFluff.images,
            ),
        ])
    }

    @Test
    func `Version has the fluff that its creature holds`() throws {
        let container = try Self.decode(#"""
        {
            "monster": [
                {
                    "name": "Goblin",
                    "source": "HB",
                    "fluff": {"entries": ["Goblins are small."]},
                    "_versions": [{"name": "Goblin Boss", "source": "HB"}]
                }
            ]
        }
        """#)
        #expect(container.fluff.map(\.name) == ["Goblin"])
        #expect(container.creatures.map(\.name) == ["Goblin", "Goblin Boss"])
        #expect(container.creatures.map(\.hasFluff) == [true, true])
    }

    @Test
    func `Missing fluff is listed`() throws {
        let container = try Self.decode(#"""
        {
            "monster": [
                {
                    "name": "Goblin Boss",
                    "source": "HB",
                    "fluff": {"_monsterFluff": {"name": "Goblin", "source": "MM"}}
                }
            ]
        }
        """#)
        #expect(container.unresolved == UnresolvedCopiesError([.creatureFluff: ["Goblin|MM"]]))
        #expect(container.fluff == [])
        #expect(container.creatures.map(\.hasFluff) == [false])
    }
}
