//
//  Item+Trait+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct ItemTraitTagCodingTests {
    @Test(arguments: Item.Trait.tags)
    func `Tagged values`(value: Item.Trait, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: value,
            configuration: .tag,
        )
    }
}
