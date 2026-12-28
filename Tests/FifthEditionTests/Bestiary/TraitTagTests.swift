//
//  TraitTagTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct TraitTagCodableTests {
    @Test(arguments: TraitTag.allCases)
    func `Trait tags`(traitTag: TraitTag) throws {
        try testCodable(
            json: """
            "\(traitTag.rawValue)"
            """,
            value: traitTag,
        )
    }
}
