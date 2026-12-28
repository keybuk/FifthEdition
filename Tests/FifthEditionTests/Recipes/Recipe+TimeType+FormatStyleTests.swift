//
//  Recipe+TimeType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RecipeTimeTypeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (Recipe.TimeType.total, "Total"),
        (.preparation, "Preparation"),
        (.cooking, "Cooking"),
        (.init(rawValue: "cold fermentation"), "Cold Fermentation"),
    ])
    func `recipeTimeType formats type`(timeType: Recipe.TimeType, expected: String) {
        let formatter: Recipe.TimeType.FormatStyle = .recipeTimeType.locale(Self.locale)
        let formatted = formatter.format(timeType)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(timeType)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.recipeTimeType == timeType)
    }
}
