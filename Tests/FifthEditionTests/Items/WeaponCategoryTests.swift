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

    @Test
    func `Weapon category from homebrew`() throws {
        try testCodable(json: #""SpideySense""#, value: WeaponCategory(rawValue: "SpideySense"))
    }
}

struct WeaponCategoryComparableTests {
    @Test
    func `Simple weapons are sorted before martial weapons`() {
        #expect([.martial, .simple].sorted() == [WeaponCategory.simple, .martial])
    }

    @Test
    func `Categories from homebrew are sorted after the others by name`() {
        let advanced = WeaponCategory(rawValue: "advanced")
        let psionic = WeaponCategory(rawValue: "psionic")
        #expect([psionic, .martial, advanced, .simple].sorted() == [.simple, .martial, advanced, psionic])
    }

    @Test
    func `Equal values don't compare less than each other`() {
        #expect(!(WeaponCategory.simple < WeaponCategory.simple))
        #expect(!(WeaponCategory(rawValue: "advanced") < WeaponCategory(rawValue: "advanced")))
    }
}
