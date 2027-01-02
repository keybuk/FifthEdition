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
    func `Recipes with recipes and fluff`() throws {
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
                ],
                "recipeFluff": [
                    {
                        "name": "Iron Rations",
                        "source": "HF",
                        "entries": [
                            "Contains no iron."
                        ]
                    }
                ]
            }
            """,
            value: Recipes(
                recipes: [Recipe(name: "Iron Rations", source: "HF", ingredients: [], instructions: [])],
                fluff: [Fluff(name: "Iron Rations", source: "HF", entries: ["Contains no iron."])],
            ),
        )
    }
}
