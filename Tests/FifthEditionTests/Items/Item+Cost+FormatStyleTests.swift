//
//  Item+Cost+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemCostFormatStyleTests {
    @Test
    func `Cost in gold`() {
        let formatted = Item.Cost.copper(150_000).formatted(.itemCost().locale(Locale(identifier: "en_US")))
        #expect(formatted == "1,500 GP")
    }

    @Test
    func `Cost in lowercase`() {
        let formatted = Item.Cost.copper(1500).formatted(.itemCost(case: .lowercased))
        #expect(formatted == "15 gp")
    }

    @Test
    func `Cost in several coins`() {
        let formatted = Item.Cost.copper(1557).formatted()
        #expect(formatted == "15 GP, 5 SP, 7 CP")
    }

    @Test
    func `Cost of part of a coin`() {
        let formatted = Item.Cost.copper(0.5).formatted(.itemCost().locale(Locale(identifier: "en_US")))
        #expect(formatted == "0.5 CP")
    }

    @Test
    func `Cost of nothing`() {
        let formatted = Item.Cost.copper(0).formatted()
        #expect(formatted == "0 GP")
    }

    @Test
    func `Cost that depends on another item`() {
        let formatted = Item.Cost.multiple(4).formatted()
        #expect(formatted == "base value ×4")
    }
}
