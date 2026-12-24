//
//  ItemMasteryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemMasteryCodableTests {
    @Test
    func `Known value`() throws {
        try testCodable(json: "\"Sap\"", value: ItemMastery.sap)
    }

    @Test
    func `Unknown value`() throws {
        try testCodable(json: "\"SpideySense\"", value: ItemMastery(rawValue: "SpideySense"))
    }
}

struct ItemMasteryComparableTests {
    @Test
    func `Values compare in order`() {
        #expect(ItemMastery.cleave < ItemMastery.sap)
        #expect(ItemMastery.sap < ItemMastery.vex)
        #expect(ItemMastery.cleave < ItemMastery.vex)
    }

    @Test
    func `Values don't compare less than those before them`() {
        #expect(!(ItemMastery.sap < ItemMastery.cleave))
        #expect(!(ItemMastery.vex < ItemMastery.sap))
    }

    @Test
    func `Equal values don't compare less than each other`() {
        #expect(!(ItemMastery.cleave < ItemMastery.cleave))
    }
}
