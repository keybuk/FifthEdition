//
//  Entry+TextTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import Testing
@testable import FifthEdition

struct EntryTextTests {
    @Test(arguments: [
        Entry.string("advantage against humanoids"),
        .integer(1200),
        .inline(.init(entries: ["advantage against ", .integer(2), " {@b humanoids}"])),
        .inlineBlock(.init(entries: ["advantage against ", .integer(2), " {@b humanoids}"])),
    ])
    func `isText is true for text`(entry: Entry) {
        #expect(entry.isText)
    }

    @Test(arguments: [
        Entry.entries(.init(entries: ["advantage against humanoids"])),
        .inline(.init(entries: ["advantage against ", .entries(.init(entries: ["humanoids"]))])),
        .hr,
    ])
    func `isText is false for an entry that is not text`(entry: Entry) {
        #expect(!entry.isText)
    }
}
