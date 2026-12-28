//
//  RecipesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct RecipesCodableTests {
    @Test
    func `Recipes with recipes`() throws {
        try testCodable(
            json: """
            {
                "recipe": [
                    {
                        "name": "Iron Rations",
                        "source": "HF",
                        "ingredients": [],
                        "instructions": []
                    }
                ]
            }
            """,
            value: Recipes(
                recipes: [Recipe(name: "Iron Rations", source: "HF", ingredients: [], instructions: [])],
            ),
        )
    }
}
