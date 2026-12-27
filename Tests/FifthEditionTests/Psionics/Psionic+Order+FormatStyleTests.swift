//
//  Psionic+Order+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PsionicOrderFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(Psionic.Order, String)] = [
        (.avatar, "Avatar"),
        (.awakened, "Awakened"),
        (.immortal, "Immortal"),
        (.nomad, "Nomad"),
        (.wuJen, "Wu Jen"),
        (.init(rawValue: "SpideySense"), "SpideySense"),
    ]

    @Test(arguments: expectedValues)
    func `psionicOrder formats order`(order: Psionic.Order, expected: String) {
        let formatter: Psionic.Order.FormatStyle = .psionicOrder.locale(Self.locale)
        let formatted = formatter.format(order)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(order)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.psionicOrder == order)
    }

    @Test
    func `Every option has an expected value`() {
        #expect(Set(Psionic.Order.allCases).isSubset(of: Self.expectedValues.map(\.0)))
    }
}
