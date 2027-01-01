//
//  InlineFluff+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct InlineFluffCodableTests {
    /// Decodes the inline fluff of a creature.
    /// - Parameter json: Data of the fluff.
    /// - Returns: The decoded fluff.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String) throws -> InlineFluff {
        try JSONDecoder().decode(InlineFluff.self, from: Data(json.utf8), configuration: .creatureFluff)
    }

    @Test
    func `Inline fluff with entries`() throws {
        let fluff = try Self.decode(#"{"entries": ["Goblins are small."], "images": null}"#)
        #expect(fluff == InlineFluff(entries: ["Goblins are small."], images: []))
    }

    @Test
    func `Inline fluff with a replacement`() throws {
        let fluff = try Self.decode(#"{"_monsterFluff": {"name": "Goblin", "source": "MM"}}"#)
        #expect(fluff == InlineFluff(entries: [], images: [], replacement: "Goblin|MM"))
    }

    @Test
    func `Inline fluff with an addition`() throws {
        let fluff = try Self.decode(#"""
        {"entries": ["Goblins are small."], "_appendMonsterFluff": {"name": "Goblin", "source": "MM"}}
        """#)
        #expect(fluff == InlineFluff(entries: ["Goblins are small."], images: [], addition: "Goblin|MM"))
    }

    @Test
    func `Reference to fluff of another kind throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode(#"{"_itemFluff": {"name": "Shortsword", "source": "PHB"}}"#)
        }
    }
}
