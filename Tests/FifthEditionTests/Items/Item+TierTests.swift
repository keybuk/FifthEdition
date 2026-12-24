//
//  Item+TierTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemTierComparableTests {
    @Test
    func `Minor items compare less than major ones`() {
        #expect(Item.Tier.minor < Item.Tier.major)
        #expect(!(Item.Tier.major < Item.Tier.minor))
        #expect(!(Item.Tier.minor < Item.Tier.minor))
    }
}
