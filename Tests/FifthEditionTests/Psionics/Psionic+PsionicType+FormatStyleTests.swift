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
    func `psionicType formats types with names`() {
        let greaterDiscipline = Psionic.PsionicType(rawValue: "GD")
        let formatter: Psionic.PsionicType.FormatStyle = .psionicType(names: [greaterDiscipline: "Greater Discipline"])
            .locale(Self.locale)
        #expect(formatter.format(greaterDiscipline) == "Greater Discipline")
        #expect(formatter.attributed.format(greaterDiscipline).psionicType == greaterDiscipline)
        #expect(formatter.format(.talent) == "Talent")
        #expect(formatter.format(.init(rawValue: "LD")) == "LD")
    }

    @Test
    func `Format style is coded with its names`() throws {
        let formatter = Psionic.PsionicType.FormatStyle(
            names: [Psionic.PsionicType(rawValue: "GD"): "Greater Discipline"],
            locale: Self.locale,
        )
        let data = try JSONEncoder().encode(formatter)
        #expect(try JSONDecoder().decode(Psionic.PsionicType.FormatStyle.self, from: data) == formatter)
    }

    @Test
    func `Every option has an expected value`() {
        #expect(Set(Psionic.PsionicType.allCases).isSubset(of: Self.expectedValues.map(\.0)))
    }
}
