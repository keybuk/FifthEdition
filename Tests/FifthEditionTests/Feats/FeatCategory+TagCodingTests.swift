//
//  FeatCategory+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct FeatCategoryTagCodingTests {
    @Test(arguments: FeatCategory.tags)
    func `Tagged feat categories`(featCategory: FeatCategory, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: featCategory,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged feat categories set`() throws {
        try testCodable(
            json: """
            [
                "FS",
                "O"
            ]
            """,
            value: Set<FeatCategory>([
                .fightingStyle,
                .origin,
            ]),
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a category of feats`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: FeatCategory(rawValue: "SpideySense"),
            configuration: .tag,
        )
    }
}
