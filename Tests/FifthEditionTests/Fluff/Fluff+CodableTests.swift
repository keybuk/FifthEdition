//
//  Fluff+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Testing
@testable import FifthEdition

struct FluffCodableTests {
    @Test
    func `Fluff of a creature`() throws {
        try testCodable(
            json: """
            {
                "name": "Goblin",
                "preserveName": true,
                "source": "MM",
                "images": [{"type": "image", "href": {"type": "internal", "path": "bestiary/MM/Goblin.webp"}}],
                "entries": ["Goblins are small."]
            }
            """,
            value: Fluff<Creature>(
                name: "Goblin",
                source: "MM",
                entries: ["Goblins are small."],
                preservesName: true,
                images: [Entry.Image(href: .path("bestiary/MM/Goblin.webp"))],
            ),
        )
    }

    @Test
    func `Fluff of a subclass`() throws {
        try testCodable(
            json: """
            {
                "name": "Path of the Berserker",
                "shortName": "Berserker",
                "source": "XPHB",
                "className": "Barbarian",
                "classSource": "XPHB"
            }
            """,
            value: Fluff<Creature>(
                name: "Path of the Berserker",
                shortName: "Berserker",
                source: "XPHB",
                parent: "Barbarian|XPHB",
            ),
        )
    }

    @Test
    func `Copied fluff`() throws {
        try testCodable(
            json: """
            {"name": "Goblin Boss", "source": "MM", "_copyOf": {"name": "Goblin", "source": "MM"}}
            """,
            value: Fluff<Creature>(
                name: "Goblin Boss",
                source: "MM",
                copyOf: FluffIdentifier("Goblin", source: "MM"),
            ),
        )
    }
}
