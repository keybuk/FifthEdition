//
//  Item+PoisonTypeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemPoisonTypeComparableTests {
    @Test
    func `Values compare in order`() {
        #expect(Item.PoisonType.contact < Item.PoisonType.ingested)
        #expect(Item.PoisonType.ingested < Item.PoisonType.injury)
        #expect(Item.PoisonType.contact < Item.PoisonType.injury)
    }

    @Test
    func `Values don't compare less than those before them`() {
        #expect(!(Item.PoisonType.ingested < Item.PoisonType.contact))
        #expect(!(Item.PoisonType.injury < Item.PoisonType.ingested))
    }

    @Test
    func `Equal values don't compare less than each other`() {
        #expect(!(Item.PoisonType.contact < Item.PoisonType.contact))
    }
}
