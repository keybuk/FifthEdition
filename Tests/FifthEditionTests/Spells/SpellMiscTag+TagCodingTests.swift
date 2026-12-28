//
//  SpellMiscTag+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct SpellMiscTagTagCodingTests {
    @Test(arguments: SpellMiscTag.tags)
    func `Tagged spell misc tags`(spellMiscTag: SpellMiscTag, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: spellMiscTag,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged spell misc tags set`() throws {
        try testCodable(
            json: """
            [
                "HL",
                "SCL"
            ]
            """,
            value: Set<SpellMiscTag>([
                .healing,
                .scalingEffects,
            ]),
            configuration: .tag,
        )
    }
}
