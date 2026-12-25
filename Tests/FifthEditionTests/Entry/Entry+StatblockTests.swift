//
//  Entry+StatblockTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct EntryStatblockStyleTests {
    static let expectedValues: [(Entry.Statblock.Style, String)] = [
        (.inset, "inset"),
        (.narrow, "narrow"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(style: Entry.Statblock.Style, rawValue: String) {
        #expect(style.rawValue == rawValue)
        #expect(Entry.Statblock.Style(rawValue: rawValue) == style)
    }

    @Test
    func `Unknown style has no case`() {
        #expect(Entry.Statblock.Style(rawValue: "SpideySense") == nil)
    }
}
