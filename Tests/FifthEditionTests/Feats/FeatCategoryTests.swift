//
//  FeatCategoryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct FeatCategoryComparableTests {
    @Test
    func `Categories are sorted by name`() {
        let featCategories: Set<FeatCategory> = [.origin, .general, .darkGift, .fightingStyle]
        #expect(featCategories.sorted() == [.darkGift, .fightingStyle, .general, .origin])
    }
}
