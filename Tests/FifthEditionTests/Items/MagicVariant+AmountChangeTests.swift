//
//  MagicVariant+AmountChangeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct MagicVariantAmountChangeTests {
    @Test
    func `Adding to an amount`() {
        #expect(MagicVariant.AmountChange.adding(50000).applied(to: 1500) == 51500)
    }

    @Test
    func `Multiplying an amount`() {
        #expect(MagicVariant.AmountChange.multiplying(4).applied(to: 1500) == 6000)
    }

    @Test(arguments: [
        ("[[baseItem.value]] + 50000", MagicVariant.AmountChange.adding(50000)),
        ("[[baseItem.value]] * 1.5", .multiplying(1.5)),
    ])
    func `Expression for a change`(string: String, change: MagicVariant.AmountChange) {
        #expect(MagicVariant.AmountChange(string: string, property: "value") == change)
        #expect(change.string(property: "value") == string)
    }

    @Test(arguments: ["[[baseItem.weight]] + 1", "[[baseItem.value]] - 1", "[[baseItem.value]] + 1d6", "50000"])
    func `Unknown expression for a change`(string: String) {
        #expect(MagicVariant.AmountChange(string: string, property: "value") == nil)
    }
}
