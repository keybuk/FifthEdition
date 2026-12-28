//
//  Entry+Ingredient+ScalingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryIngredientScalingTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        ("{=amount1/v} cup milk", 0.33, 3, "1 cup milk"),
        ("{=amount1/v} cup milk", 0.33, 0.5, "⅙ cup milk"),
        ("{=amount1/v} cup milk", 0.67, 2, "1⅓ cups milk"),
        ("{=amount1/v} cup milk", 1, 2, "2 cups milk"),
        ("{=amount1/v} cups milk", 2, 0.5, "1 cup milk"),
        ("{=amount1/v} cups milk", 2, 2, "4 cups milk"),
        ("{=amount1/v} Dashes bitters", 2, 0.5, "1 dash bitters"),
        ("{=amount1/v} 14-ounce can beans", 1, 2, "2 14-ounce cans beans"),
        ("{=amount1/v} (½-inch) piece ginger", 1, 2, "2 (½-inch) pieces ginger"),
        ("{=amount1/v} potatoes, cut into cubes", 2, 0.5, "1 potatoes, cut into cubes"),
        ("{=amount1/v} teaspoons ground cloves", 2, 0.5, "1 teaspoon ground cloves"),
        ("{=amount1/c} {@unit {=amount1/c}|egg|eggs}", 1, 2, "2 eggs"),
        ("{=amount1/xt} cup milk", 1, 1.5, "One and one-half cups milk"),
        ("{=amount1/c} cup milk", 1, 0.5, "1 cup milk"),
        ("{=amount1/c} cups milk", 1.5, 0.5, "1 cup milk"),
        ("{=amount1/v}-inch piece ginger", 1, 2, "2-inch piece ginger"),
        ("Salt", 1, 2, "Salt"),
    ] as [(String, Double, Double, String)])
    func `Ingredient is scaled`(entry: String, amount: Double, factor: Double, expected: String) throws {
        let ingredient = Entry.Ingredient(entry: .string(entry), amounts: [1: amount]).scaled(by: factor)
        let attributed = try #require(AttributedString(entry: .ingredient(ingredient), locale: Self.locale))
        #expect(String(attributed.characters) == expected)
        #expect(ingredient.originalAmounts == [1: amount])
    }

    @Test
    func `Each amount has its own unit`() {
        let ingredient = Entry.Ingredient(
            entry: "{=amount1/v} cup nuts (about {=amount2/v} ounces) or {@b more}",
            amounts: [1: 0.75, 2: 3],
        ).scaled(by: 2)
        #expect(ingredient.entry == "{=amount1/v} cups nuts (about {=amount2/v} ounces) or {@b more}")
    }

    @Test(arguments: [
        ("{=amount1/v} ({=amount2/v}-ounce) cans beans", 0.5, "1 (15-ounce) can beans"),
        ("{=amount1/v} ({=amount2/v}- to {=amount3/v}-ounce) logs cheese", 0.5, "1 (15- to 16-ounce) log cheese"),
        ("{=amount1/v} carrots, cut into {=amount2/v}-inch slices", 2, "4 carrots, cut into 15-inch slices"),
        ("{=amount1/v} squash, sliced {=amount2/v} inches thick", 2, "4 squash, sliced 15 inches thick"),
        ("{=amount1/v} hens ({=amount2/v} to {=amount3/v} ounces each)", 2, "4 hens (15 to 16 ounces each)"),
        ("{=amount1/v} hens (about {=amount2/v} ounces)", 2, "4 hens (about 30 ounces)"),
        ("{=amount1/v}-inch piece ginger", 2, "4-inch piece ginger"),
        ("{=amount1/v}- to {=amount2/v}-inch piece ginger", 2, "4- to 30-inch piece ginger"),
    ] as [(String, Double, String)])
    func `Size stays the same`(entry: String, factor: Double, expected: String) throws {
        let ingredient = Entry.Ingredient(entry: .string(entry), amounts: [1: 2, 2: 15, 3: 16]).scaled(by: factor)
        let attributed = try #require(AttributedString(entry: .ingredient(ingredient), locale: Self.locale))
        #expect(String(attributed.characters) == expected)
    }

    @Test
    func `Unit of a number in parentheses stays the same`() {
        let ingredient = Entry.Ingredient(entry: "{=amount1/v} hens (about 2 pounds each)", amounts: [1: 2])
            .scaled(by: 0.5)
        #expect(ingredient.entry == "{=amount1/v} hens (about 2 pounds each)")
    }

    @Test
    func `Changed amount has a note of the original`() throws {
        let ingredient = Entry.Ingredient(
            entry: "{=amount1/v} cup milk or {=amount2/c} eggs",
            amounts: [1: 0.33, 2: 0.75],
        ).scaled(by: 0.5)
        let attributed = try #require(AttributedString(entry: .ingredient(ingredient), locale: Self.locale))
        #expect(attributed.runs.compactMap(\.tooltip) == ["In the original recipe: ⅓"])
    }

    @Test
    func `Scaling back gives the original text without a note`() throws {
        let ingredient = Entry.Ingredient(entry: "{=amount1/v} cup milk", amounts: [1: 0.33])
            .scaled(by: 4)
            .scaled(by: 0.25)
        let attributed = try #require(AttributedString(entry: .ingredient(ingredient), locale: Self.locale))
        #expect(String(attributed.characters) == "⅓ cup milk")
        #expect(attributed.runs.compactMap(\.tooltip) == [])
        #expect(ingredient.originalAmounts == [1: 0.33])
    }
}
