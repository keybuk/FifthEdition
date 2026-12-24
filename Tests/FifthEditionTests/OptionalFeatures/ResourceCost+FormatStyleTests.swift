//
//  ResourceCost+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ResourceCostFormatStyleTests {
    static let expectedValues: [(ResourceCost, String)] = [
        (ResourceCost("Superiority Die"), "1 Superiority Die"),
        (ResourceCost("Superiority Die", amount: 2...2), "2 Superiority Dice"),
        (ResourceCost("Sorcery Point", amount: 1...9), "1–9 Sorcery Points"),
        (ResourceCost("Sorcery Point", amount: 1000...1000), "1,000 Sorcery Points"),
    ]

    @Test(arguments: expectedValues)
    func `resourceCost formats cost`(cost: ResourceCost, expected: String) {
        let style = ResourceCost.FormatStyle().locale(Locale(identifier: "en_US"))
        #expect(style.format(cost) == expected)

        let attributed = style.attributed.format(cost)
        #expect(String(attributed.characters) == expected)
        #expect(attributed.resourceCost == cost)
    }
}
