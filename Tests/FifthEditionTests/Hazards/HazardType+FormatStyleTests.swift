//
//  HazardType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct HazardTypeFormatStyleTests {
    @Test
    func `Type of hazard`() {
        let formatted = HazardType.wilderness.formatted()
        #expect(formatted == "Wilderness Hazard")
    }

    @Test
    func `Type of hazard with the first word capitalized`() {
        let formatted = HazardType.wilderness.formatted(.hazardType(case: .firstCapitalized))
        #expect(formatted == "Wilderness hazard")
    }
}
