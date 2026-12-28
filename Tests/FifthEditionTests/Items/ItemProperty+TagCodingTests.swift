//
//  ItemProperty+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct ItemPropertyTagCodingTests {
    @Test(arguments: ItemProperty.tags)
    func `Tagged item properties`(itemProperty: ItemProperty, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: itemProperty,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a property of an item`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: ItemProperty(rawValue: "SpideySense"),
            configuration: .tag,
        )
    }
}
