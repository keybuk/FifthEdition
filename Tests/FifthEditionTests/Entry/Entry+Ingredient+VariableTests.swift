//
//  Entry+Ingredient+VariableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryIngredientVariableTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        ("amount1", 1.5, "1.5"),
        ("amount1", 2, "2"),
        ("amount1", 1000, "1,000"),
        ("amount1/v", 1.5, "1½"),
        ("amount1/v", 0.33, "⅓"),
        ("amount1/v", 0.3, "0.3"),
        ("amount1/v", 750, "750"),
        ("amount1/c", 1.5, "2"),
        ("amount1/f", 1.5, "1"),
        ("amount1/r", 1.5, "2"),
        ("amount1/x", 3, "three"),
        ("amount1/xt", 0.5, "One-half"),
        ("amount1/xt", 1.5, "One and one-half"),
        ("amount1/cxt", 2.5, "Three"),
        ("amount1/x", 0.3, "0.3"),
    ] as [(String, Double, String)])
    func `Text for an amount`(name: String, amount: Double, expected: String) throws {
        let variable = try #require(Entry.Ingredient.Variable(name))
        #expect(variable.text(for: amount, locale: Self.locale) == expected)
    }

    @Test
    func `Words are in English whatever the locale`() throws {
        let variable = try #require(Entry.Ingredient.Variable("amount1/x"))
        #expect(variable.text(for: 2, locale: Locale(identifier: "sv_SE")) == "two")
    }

    @Test
    func `Number of the amount`() {
        #expect(Entry.Ingredient.Variable("amount12/v") == Entry.Ingredient.Variable(index: 12, notation: .fraction))
    }

    @Test(arguments: ["bonusAc", "amount", "amount1/q", "amount1*16", ""])
    func `Name that is not an amount`(name: String) {
        #expect(Entry.Ingredient.Variable(name) == nil)
    }
}
