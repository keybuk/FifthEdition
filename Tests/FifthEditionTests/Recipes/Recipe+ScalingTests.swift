//
//  Recipe+ScalingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RecipeScalingTests {
    static let recipe = Recipe(
        name: "Owlbear Milk",
        source: "HF",
        makes: "about 2 quarts",
        serves: .init(4...6, note: "as a snack"),
        time: [.total: 30...30],
        ingredients: [.ingredient(.init(entry: "{=amount1/v} cup milk", amounts: [1: 1]))],
        equipment: [.ingredient(.init(entry: "{=amount1/x} owlbears", amounts: [1: 2]))],
        instructions: ["Milk 1 owlbear."],
    )

    @Test
    func `Amounts and servings are multiplied`() {
        var expected = Self.recipe
        expected.scale = 2
        expected.serves = .init(8...12, note: "as a snack")
        expected.ingredients = [
            .ingredient(.init(entry: "{=amount1/v} cups milk", amounts: [1: 2], originalAmounts: [1: 1])),
        ]
        expected.equipment = [
            .ingredient(.init(entry: "{=amount1/x} owlbears", amounts: [1: 4], originalAmounts: [1: 2])),
        ]
        #expect(Self.recipe.scaled(by: 2) == expected)
    }

    @Test
    func `Recipe is scaled again`() {
        let recipe = Self.recipe.scaled(by: 3).scaled(by: 0.5)
        #expect(recipe.scale == 1.5)
        #expect(recipe.serves?.count == 6...9)
    }

    @Test
    func `Scale and original amounts are not encoded`() throws {
        let data = try JSONEncoder().encode(Self.recipe.scaled(by: 2))
        let recipe = try JSONDecoder().decode(Recipe.self, from: data)
        #expect(recipe.scale == 1)
        #expect(recipe.ingredients == [.ingredient(.init(entry: "{=amount1/v} cups milk", amounts: [1: 2]))])
    }
}
