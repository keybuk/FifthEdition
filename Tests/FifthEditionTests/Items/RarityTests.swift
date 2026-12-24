//
//  RarityTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct RarityComparableTests {
    @Test
    func `Values compare in order`() {
        #expect(Rarity.none < Rarity.veryRare)
        #expect(Rarity.veryRare < Rarity.artifact)
        #expect(Rarity.none < Rarity.artifact)
    }

    @Test
    func `Values don't compare less than those before them`() {
        #expect(!(Rarity.veryRare < Rarity.none))
        #expect(!(Rarity.artifact < Rarity.veryRare))
    }

    @Test
    func `Equal values don't compare less than each other`() {
        #expect(!(Rarity.none < Rarity.none))
    }
}
