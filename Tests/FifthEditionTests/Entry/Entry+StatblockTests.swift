//
//  Entry+StatblockTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct EntryStatblockSlotSizeTests {
    static let expectedValues: [(Entry.Statblock.SlotSize, String)] = [
        (.pixels120, "120"),
        (.pixels200, "200"),
        (.pixels360, "360"),
        (.pixels600, "600"),
        (.pixels800, "800"),
        (.pixels1000, "1000"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(slotSize: Entry.Statblock.SlotSize, rawValue: String) {
        #expect(slotSize.rawValue == rawValue)
        #expect(Entry.Statblock.SlotSize(rawValue: rawValue) == slotSize)
    }

    @Test
    func `Unknown slot size has no case`() {
        #expect(Entry.Statblock.SlotSize(rawValue: "121") == nil)
    }
}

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
