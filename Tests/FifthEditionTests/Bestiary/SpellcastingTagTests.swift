//
//  SpellcastingTagTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct SpellcastingTagCodableTests {
    @Test(arguments: SpellcastingTag.allCases)
    func `Spellcasting tags`(spellcastingTag: SpellcastingTag) throws {
        try testCodable(
            json: """
            "\(spellcastingTag.rawValue)"
            """,
            value: spellcastingTag,
        )
    }
}
