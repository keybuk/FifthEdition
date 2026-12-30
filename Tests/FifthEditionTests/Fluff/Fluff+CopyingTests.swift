//
//  Fluff+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct FluffCopyingTests {
    /// Image of a goblin.
    static let image = Entry.Image(href: .path("bestiary/MM/Goblin.webp"))

    /// Fluff that the copies start from.
    static let parent = Fluff<Creature>(
        name: "Goblin",
        source: "MM",
        entries: ["Goblins are small."],
        preservesName: true,
        images: [image],
    )

    /// Decodes a copy of the parent.
    /// - Parameters:
    ///   - changes: Data of the changes that the copy makes.
    ///   - properties: Data of the properties that the copy has of its own, each after a comma.
    /// - Returns: The copy.
    /// - Throws: Any error from decoding.
    static func copy(changes: String = "{}", properties: String = "") throws -> Fluff<Creature> {
        try decodeCopy(
            json: """
            {
                "name": "Goblin Boss",
                "source": "MM",
                "_copy": {"name": "Goblin", "source": "MM", "_mod": \(changes)}
                \(properties)
            }
            """,
            of: parent,
        )
    }

    @Test
    func `Copy takes what it leaves out`() throws {
        #expect(try Self.copy() == Fluff(
            name: "Goblin Boss",
            source: "MM",
            copyOf: FluffIdentifier("Goblin", source: "MM"),
            entries: ["Goblins are small."],
            preservesName: true,
            images: [Self.image],
        ))
    }

    @Test
    func `Copy with null images has none`() throws {
        let copy = try Self.copy(properties: #", "images": null"#)
        #expect(copy.images == [])
        #expect(copy.entries == Self.parent.entries)
    }

    @Test
    func `Copy changes its entries`() throws {
        let copy = try Self.copy(changes: #"{"entries": {"mode": "prependArr", "items": "Bosses aren't."}}"#)
        #expect(copy.entries == ["Bosses aren't.", "Goblins are small."])
    }

    @Test
    func `Copy sets its entries`() throws {
        let copy = try Self.copy(changes: #"{"entries": {"mode": "setProp", "value": ["Bosses aren't."]}}"#)
        #expect(copy.entries == ["Bosses aren't."])
    }

    @Test
    func `Copy changes its images`() throws {
        let copy = try Self.copy(changes: """
        {
            "images": {
                "mode": "appendArr",
                "items": {"type": "image", "href": {"type": "internal", "path": "bestiary/MM/Goblin Boss.webp"}}
            }
        }
        """)
        #expect(copy.images == [Self.image, Entry.Image(href: .path("bestiary/MM/Goblin Boss.webp"))])
    }

    @Test(arguments: [
        #"{"images": {"mode": "appendArr", "items": "Not an image"}}"#,
        #"{"name": {"mode": "replaceTxt", "replace": "Goblin", "with": "Hobgoblin"}}"#,
    ])
    func `Copy throws on a change that can't be made`(changes: String) {
        #expect(throws: DecodingError.self) {
            try Self.copy(changes: changes)
        }
    }
}
