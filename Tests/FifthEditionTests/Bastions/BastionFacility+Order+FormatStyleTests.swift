//
//  BastionFacility+Order+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BastionFacilityOrderFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(BastionFacility.Order, String)] = [
        (.craft, "Craft"),
        (.empower, "Empower"),
        (.harvest, "Harvest"),
        (.maintain, "Maintain"),
        (.recruit, "Recruit"),
        (.research, "Research"),
        (.trade, "Trade"),
        (.init(rawValue: "spideySense"), "spideySense"),
    ]

    @Test(arguments: expectedValues)
    func `bastionFacilityOrder formats order`(order: BastionFacility.Order, expected: String) {
        let formatter: BastionFacility.Order.FormatStyle = .bastionFacilityOrder.locale(Self.locale)
        let formatted = formatter.format(order)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(order)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.bastionFacilityOrder == order)
    }

    @Test
    func `Every option has an expected value`() {
        #expect(Set(BastionFacility.Order.allCases).isSubset(of: Self.expectedValues.map(\.0)))
    }

    @Test
    func `bastionFacilityOrders formats a list of orders`() {
        let formatted = ([.trade, .craft, .research] as Set<BastionFacility.Order>)
            .formatted(.bastionFacilityOrders().locale(Self.locale))
        #expect(formatted == "Craft, Research, or Trade")
    }
}
