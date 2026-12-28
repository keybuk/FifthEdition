//
//  Recipe+Diet+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct RecipeDietTagCodingTests {
    @Test(arguments: Recipe.Diet.tags)
    func `Tagged diets`(diet: Recipe.Diet, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: diet,
            configuration: .tag,
        )
    }
}
