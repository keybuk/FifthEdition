//
//  WeaponCategoryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct WeaponCategoryCodableTests {
    @Test(arguments: WeaponCategory.allCases)
    func `Weapon categories`(weaponCategory: WeaponCategory) throws {
        try testCodable(
            json: """
            "\(weaponCategory.rawValue)"
            """,
            value: weaponCategory,
        )
    }
}

struct WeaponCategoryComparableTests {
    @Test
    func `Simple weapons are sorted before martial weapons`() {
        #expect([.martial, .simple].sorted() == [WeaponCategory.simple, .martial])
    }
}
