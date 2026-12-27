//
//  BastionFacility+HirelingCount+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BastionFacilityHirelingCountFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: [
        (BastionFacility.HirelingCount(.exact(4)), "4"),
        (.init(.exact(2), space: .vast), "2 (Vast)"),
        (.init(.range(1...3)), "1–3"),
        (.init(.range(1...3), space: .roomy), "1–3 (Roomy)"),
        (.init(.atLeast(2)), "2+ (see below)"),
        (.init(.atLeast(2), space: .vast), "2+ (Vast; see below)"),
    ])
    func `bastionFacilityHirelingCount formats count`(count: BastionFacility.HirelingCount, expected: String) {
        let formatter: BastionFacility.HirelingCount.FormatStyle = .bastionFacilityHirelingCount.locale(Self.locale)
        let formatted = formatter.format(count)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(count)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.bastionFacilityHirelingCount == count)
    }

    @Test
    func `bastionFacilityHirelingCounts formats a list of counts`() {
        let formatted = ([
            .init(.exact(4), space: .vast),
            .init(.exact(1), space: .roomy),
        ] as Set<BastionFacility.HirelingCount>)
            .formatted(.bastionFacilityHirelingCounts().locale(Self.locale))
        #expect(formatted == "1 (Roomy) or 4 (Vast)")
    }
}
