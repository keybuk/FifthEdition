//
//  FeatCategory+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct FeatCategoryFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(FeatCategory, String)] = [
        (.darkGift, "Dark Gift Feat"),
        (.dragonmark, "Dragonmark Feat"),
        (.epicBoon, "Epic Boon Feat"),
        (.fightingStyle, "Fighting Style Feat"),
        (.paladinFightingStyle, "Fighting Style Replacement (Paladin)"),
        (.rangerFightingStyle, "Fighting Style Replacement (Ranger)"),
        (.general, "General Feat"),
        (.origin, "Origin Feat"),
    ]

    @Test(arguments: expectedValues)
    func `featCategory formats category`(featCategory: FeatCategory, expected: String) {
        let formatter: FeatCategory.FormatStyle = .featCategory().locale(Self.locale)
        let formatted = formatter.format(featCategory)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(featCategory)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.featCategory == featCategory)
    }

    @Test
    func `featCategory formats several feats`() {
        let formatted = FeatCategory.origin
            .formatted(.featCategory(form: .plural).locale(Self.locale))
        #expect(formatted == "Origin Feats")
    }

    @Test
    func `featCategory keeps the case of unknown category`() {
        let formatted = FeatCategory(rawValue: "SpideySense")
            .formatted(.featCategory().locale(Self.locale))
        #expect(formatted == "SpideySense Feat")
    }

    @Test
    func `All cases have expected values`() {
        #expect(FeatCategory.allCases.count == Self.expectedValues.count)
    }
}
