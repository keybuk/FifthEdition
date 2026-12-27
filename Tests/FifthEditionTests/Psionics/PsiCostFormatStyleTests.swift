//
//  PsiCostFormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PsiCostFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(ClosedRange<Int>, String)] = [
        (7...7, "7 psi"),
        (1...7, "1–7 psi"),
        (1000...2000, "1,000–2,000 psi"),
    ]

    @Test(arguments: expectedValues)
    func `psiCost formats cost`(cost: ClosedRange<Int>, expected: String) {
        let formatted = cost.formatted(.psiCost.locale(Self.locale))
        #expect(formatted == expected)

        let attributed = cost.formatted(.psiCost.attributed.locale(Self.locale))
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.psiCost == cost)
    }
}
