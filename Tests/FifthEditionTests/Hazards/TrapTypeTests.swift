//
//  TrapTypeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct TrapTypeTests {
    @Test
    func `isDescribedInSections is true for simple and complex traps`() {
        #expect(TrapType.allCases.filter(\.isDescribedInSections) == [.complex, .simple])
    }
}
