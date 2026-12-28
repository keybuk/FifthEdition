//
//  Recipe+Servings+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RecipeServingsFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (Recipe.Servings(4...4), "4"),
        (.init(4...6), "4 to 6"),
        (.init(4...4, note: "as a snack"), "4 as a snack"),
        (.init(6...8, note: "or 1 {@creature Volothamp Geddarm|ToA|Volo}"), "6 to 8 or 1 Volo"),
        (.init(1.5...1.5), "1½"),
        (.init(0.8...1), "0.8 to 1"),
        (.init(1000...1000), "1,000"),
    ])
    func `recipeServings formats servings`(servings: Recipe.Servings, expected: String) {
        let formatter: Recipe.Servings.FormatStyle = .recipeServings.locale(Self.locale)
        let formatted = formatter.format(servings)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(servings)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.recipeServings == servings)
    }
}
