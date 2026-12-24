//
//  TrapType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct TrapTypeFormatStyleTests {
    @Test
    func `Type of trap`() {
        let formatted = TrapType.mechanical.formatted()
        #expect(formatted == "Mechanical Trap")
    }

    @Test
    func `Type of trap with the first word capitalized`() {
        let formatted = TrapType.mechanical.formatted(.trapType(case: .firstCapitalized))
        #expect(formatted == "Mechanical trap")
    }
}
