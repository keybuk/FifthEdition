//
//  Item+AgeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemAgeComparableTests {
    @Test
    func `Values compare in order`() {
        #expect(Item.Age.renaissance < Item.Age.modern)
        #expect(Item.Age.modern < Item.Age.futuristic)
        #expect(Item.Age.renaissance < Item.Age.futuristic)
    }

    @Test
    func `Values don't compare less than those before them`() {
        #expect(!(Item.Age.modern < Item.Age.renaissance))
        #expect(!(Item.Age.futuristic < Item.Age.modern))
    }

    @Test
    func `Equal values don't compare less than each other`() {
        #expect(!(Item.Age.renaissance < Item.Age.renaissance))
    }
}
