//
//  Recipe+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RecipeCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "recipe": [
                {
                    "name": "Vegan Iron Rations",
                    "source": "HB",
                    "diet": "V",
                    "_copy": {
                        "name": "Iron Rations",
                        "source": "HF",
                        "_mod": {
                            "ingredients": {"mode": "replaceArr", "replace": {"index": 0}, "items": "Nuts"},
                            "equipment": {"mode": "appendArr", "items": "Hammer"},
                            "noteCook": {"mode": "appendArr", "items": "Sorry."}
                        }
                    }
                },
                {
                    "name": "Iron Rations",
                    "source": "HF",
                    "page": 10,
                    "serves": {"exact": 1},
                    "ingredients": ["Jerky"],
                    "instructions": ["Chew."],
                    "diet": "X"
                }
            ]
        }
        """#
        let recipes = try JSONDecoder().decode(
            Recipes.self,
            from: Data(json.utf8),
            configuration: Recipes.emptyConfiguration(editions: [:]),
        ).recipes
        #expect(recipes == [
            Recipe(
                name: "Vegan Iron Rations",
                source: "HB",
                copyOf: "Iron Rations|HF",
                serves: .init(1...1),
                ingredients: ["Nuts"],
                equipment: ["Hammer"],
                cooksNotes: ["Sorry."],
                instructions: ["Chew."],
                diet: .vegan,
            ),
            Recipe(
                name: "Iron Rations",
                source: "HF",
                page: 10,
                serves: .init(1...1),
                ingredients: ["Jerky"],
                instructions: ["Chew."],
                diet: .omnivorous,
            ),
        ])
    }

    @Test
    func `Copy of a recipe in another file needs its parent`() throws {
        let json = #"""
        {
            "recipe": [
                {"name": "Stale Rations", "source": "HB", "_copy": {"name": "Iron Rations", "source": "HF"}}
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.recipe: ["Iron Rations|HF"]])) {
            try JSONDecoder().decode(Recipes.self, from: data, configuration: Recipes.emptyConfiguration(editions: [:]))
        }

        let parent = Recipe(name: "Iron Rations", source: "HF", ingredients: ["Jerky"], instructions: ["Chew."])
        var configuration = Recipes.emptyConfiguration(editions: [:])
        Recipes(recipes: [parent]).addParents(to: &configuration)
        let recipes = try JSONDecoder().decode(Recipes.self, from: data, configuration: configuration).recipes
        #expect(recipes.map(\.ingredients) == [parent.ingredients])
        #expect(recipes.map(\.copyOf) == [parent.uid])
    }
}
