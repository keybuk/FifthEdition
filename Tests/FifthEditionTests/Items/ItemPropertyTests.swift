//
//  ItemPropertyTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemPropertyCodableTests {
    @Test
    func `Known value`() throws {
        try testCodable(json: "\"2H\"", value: ItemProperty.twoHanded)
    }

    @Test
    func `Unknown value`() throws {
        try testCodable(json: "\"SpideySense\"", value: ItemProperty(rawValue: "SpideySense"))
    }
}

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

struct ItemPropertyNameTests {
    @Test
    func `Name of an option`() {
        #expect(ItemProperty.twoHanded.name == "Two-Handed")
    }

    @Test
    func `Unknown value is its own name`() {
        #expect(ItemProperty(rawValue: "SpideySense").name == "SpideySense")
    }
}
