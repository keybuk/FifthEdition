//
//  BastionFacility+Space+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BastionFacilitySpaceFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(BastionFacility.Space, String, String)] = [
        (.cramped, "Cramped", "Cramped (4 squares, 500 GP, 20 days)"),
        (.roomy, "Roomy", "Roomy (16 squares, 1,000 GP, 45 days)"),
        (.vast, "Vast", "Vast (36 squares, 3,000 GP, 125 days)"),
        (.init(rawValue: "spideySense"), "spideySense", "spideySense"),
    ]

    @Test(arguments: expectedValues)
    func `bastionFacilitySpace formats space`(space: BastionFacility.Space, expected: String, detailed _: String) {
        let formatter: BastionFacility.Space.FormatStyle = .bastionFacilitySpace().locale(Self.locale)
        let formatted = formatter.format(space)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(space)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.bastionFacilitySpace == space)
    }

    @Test(arguments: expectedValues)
    func `bastionFacilitySpace formats space with details`(
        space: BastionFacility.Space,
        expected _: String,
        detailed: String,
    ) {
        let formatter: BastionFacility.Space.FormatStyle = .bastionFacilitySpace(details: .shown).locale(Self.locale)
        let formatted = formatter.format(space)
        #expect(formatted == detailed)

        let attributed = formatter.attributed.format(space)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.bastionFacilitySpace == space)
    }

    @Test
    func `Every option has an expected value`() {
        #expect(Set(BastionFacility.Space.allCases).isSubset(of: Self.expectedValues.map(\.0)))
    }

    @Test
    func `bastionFacilitySpaces formats a list of spaces`() {
        let formatted = ([.vast, .roomy] as Set<BastionFacility.Space>)
            .formatted(.bastionFacilitySpaces().locale(Self.locale))
        #expect(formatted == "Roomy or Vast")
    }

    @Test
    func `bastionFacilitySpaces formats a list of spaces with details`() {
        let formatted = ([.roomy, .cramped] as Set<BastionFacility.Space>)
            .formatted(.bastionFacilitySpaces(memberStyle: .bastionFacilitySpace(details: .shown)).locale(Self.locale))
        #expect(formatted == "Cramped (4 squares, 500 GP, 20 days) or Roomy (16 squares, 1,000 GP, 45 days)")
    }
}
