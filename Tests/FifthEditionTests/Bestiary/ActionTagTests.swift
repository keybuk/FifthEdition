//
//  ActionTagTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct ActionTagCodableTests {
    @Test(arguments: ActionTag.allCases)
    func `Action tags`(actionTag: ActionTag) throws {
        try testCodable(
            json: """
            "\(actionTag.rawValue)"
            """,
            value: actionTag,
        )
    }
}
