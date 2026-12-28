//
//  TrapType+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct TrapTypeTagCodingTests {
    @Test(arguments: TrapType.tags)
    func `Tagged values`(value: TrapType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: value,
            configuration: .tag,
        )
    }
}
