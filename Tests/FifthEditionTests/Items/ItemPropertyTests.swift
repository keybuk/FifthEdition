//
//  ItemPropertyTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemPropertyComparableTests {
    @Test
    func `Values compare in order`() {
        #expect(ItemProperty.ammunition < ItemProperty.reach)
        #expect(ItemProperty.reach < ItemProperty.twoHanded)
        #expect(ItemProperty.ammunition < ItemProperty.twoHanded)
    }

    @Test
    func `Values don't compare less than those before them`() {
        #expect(!(ItemProperty.reach < ItemProperty.ammunition))
        #expect(!(ItemProperty.twoHanded < ItemProperty.reach))
    }

    @Test
    func `Equal values don't compare less than each other`() {
        #expect(!(ItemProperty.ammunition < ItemProperty.ammunition))
    }
}
