//
//  SpellcastingTag+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct SpellcastingTagTagCodingTests {
    @Test(arguments: SpellcastingTag.tags)
    func `Tagged spellcasting tags`(spellcastingTag: SpellcastingTag, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: spellcastingTag,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged spellcasting tags set`() throws {
        try testCodable(
            json: """
            [
                "P",
                "I",
            ]
            """,
            value: Set<SpellcastingTag>([
                .innate,
                .psionics,
            ]),
            configuration: .tag,
        )
    }
}
