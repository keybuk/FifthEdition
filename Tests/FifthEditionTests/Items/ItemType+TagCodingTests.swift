//
//  ItemType+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct ItemTypeTagCodingTests {
    @Test(arguments: ItemType.tags)
    func `Tagged item types`(itemType: ItemType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: itemType,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a type of item`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: ItemType(rawValue: "SpideySense"),
            configuration: .tag,
        )
    }
}
