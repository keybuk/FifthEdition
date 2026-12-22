//
//  TextPropertyTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct TextPropertyTests {
    @Test
    func `defaults holds every property except name`() {
        #expect(TextProperty.defaults == Set(TextProperty.allCases).subtracting([.name]))
    }
}
