//
//  RecipeTimeFormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RecipeTimeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (1...1, "1 minute"),
        (45...45, "45 minutes"),
        (60...60, "1 hour"),
        (90...90, "1 hour, 30 minutes"),
        (1440...1440, "1 day"),
        (10...15, "10 to 15 minutes"),
        (60...120, "1 to 2 hours"),
        (1440...4320, "1 to 3 days"),
        (45...60, "45 minutes to 1 hour"),
        (90...150, "1 hour, 30 minutes to 2 hours, 30 minutes"),
    ])
    func `recipeTime formats minutes`(minutes: ClosedRange<Int>, expected: String) {
        let formatter: RecipeTimeFormatStyle = .recipeTime.locale(Self.locale)
        let formatted = formatter.format(minutes)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(minutes)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.recipeTime == minutes)
    }
}
