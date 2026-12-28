//
//  MiscTagTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct MiscTagCodableTests {
    @Test(arguments: MiscTag.allCases)
    func `Misc tag`(miscTag: MiscTag) throws {
        try testCodable(
            json: """
            "\(miscTag.rawValue)"
            """,
            value: miscTag,
        )
    }
}
