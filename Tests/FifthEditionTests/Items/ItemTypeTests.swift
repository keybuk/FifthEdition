//
//  ItemTypeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemTypeComparableTests {
    @Test
    func `Values compare in order`() {
        #expect(ItemType.ammunition < ItemType.meleeWeapon)
        #expect(ItemType.meleeWeapon < ItemType.potion)
        #expect(ItemType.ammunition < ItemType.potion)
    }

    @Test
    func `Values don't compare less than those before them`() {
        #expect(!(ItemType.meleeWeapon < ItemType.ammunition))
        #expect(!(ItemType.potion < ItemType.meleeWeapon))
    }

    @Test
    func `Equal values don't compare less than each other`() {
        #expect(!(ItemType.ammunition < ItemType.ammunition))
    }
}
