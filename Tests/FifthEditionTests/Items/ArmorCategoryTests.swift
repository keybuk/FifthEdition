//
//  ArmorCategoryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ArmorCategoryCodableTests {
    @Test(arguments: ArmorCategory.allCases)
    func `Armor categories`(armorCategory: ArmorCategory) throws {
        try testCodable(
            json: """
            "\(armorCategory.rawValue)"
            """,
            value: armorCategory,
        )
    }
}

struct ArmorCategoryComparableTests {
    @Test
    func `Categories are sorted from the lightest to the heaviest, with shields last`() {
        let armorCategories: Set<ArmorCategory> = [.shield, .heavy, .light, .medium]
        #expect(armorCategories.sorted() == [.light, .medium, .heavy, .shield])
    }
}
