//
//  UtilTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/25.
//

import Testing
@testable import FifthEdition

struct PageInitTests {
    @Test
    func `init(integerLiteral:) sets number`() {
        let ordinal: Page = 1
        #expect(ordinal == .number(1))
    }

    @Test
    func `init(stringLiteral:) sets numeral`() {
        let ordinal: Page = "A"
        #expect(ordinal == .numeral("A"))
    }
}

struct PageStringTests {
    @Test
    func `description for number`() {
        let ordinal = Page.number(1)
        #expect(String(describing: ordinal) == "1")
    }

    @Test
    func `description for numeral`() {
        let ordinal = Page.numeral("A")
        #expect(String(describing: ordinal) == "A")
    }
}
