//
//  Psionic+PsionicType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PsionicTypeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(Psionic.PsionicType, String)] = [
        (.discipline, "Discipline"),
        (.talent, "Talent"),
        (.init(rawValue: "SpideySense"), "SpideySense"),
    ]

    @Test(arguments: expectedValues)
    func `psionicType formats type`(type: Psionic.PsionicType, expected: String) {
        let formatter: Psionic.PsionicType.FormatStyle = .psionicType.locale(Self.locale)
        let formatted = formatter.format(type)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(type)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.psionicType == type)
    }

    @Test
    func `Every option has an expected value`() {
        #expect(Set(Psionic.PsionicType.allCases).isSubset(of: Self.expectedValues.map(\.0)))
    }
}
