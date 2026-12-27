//
//  Psionic+Mode+Concentration+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PsionicModeConcentrationFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(Psionic.Mode.Concentration, String)] = [
        (.init(1, .hour), "conc., 1 hr."),
        (.init(10, .minute), "conc., 10 min."),
        (.init(1, .round), "conc., 1 rnd."),
        (.init(2, .init(rawValue: "SpideySense")), "conc., 2 SpideySense."),
        (.init(1000, .minute), "conc., 1,000 min."),
    ]

    @Test(arguments: expectedValues)
    func `psionicConcentration formats concentration`(
        concentration: Psionic.Mode.Concentration,
        expected: String,
    ) {
        let formatter: Psionic.Mode.Concentration.FormatStyle = .psionicConcentration.locale(Self.locale)
        let formatted = formatter.format(concentration)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(concentration)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.psionicConcentration == concentration)
    }
}
