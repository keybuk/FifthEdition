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
        .link(.init(entry: "the {@b homepage}", href: .internal(.init(path: "index.html")))),
        .ingredient(.init(entry: "{=amount1} eggs", amounts: [1: 2])),
        .attack(.init(attackType: .melee, attackEntries: ["{@hit 5} to hit."], hitEntries: ["{@damage 1d6} damage."])),
        .inline(.init(entries: ["advantage against ", .integer(2), " {@b humanoids}"])),
        .inlineBlock(.init(entries: ["advantage against ", .integer(2), " {@b humanoids}"])),
    ])
    func `isText is true for text`(entry: Entry) {
        #expect(entry.isText)
    }

    @Test(arguments: [
        Entry.entries(.init(entries: ["advantage against humanoids"])),
        .ingredient(.init(entry: .hr)),
        .attack(.init(attackType: .melee, attackEntries: ["{@hit 5} to hit."], hitEntries: [.hr])),
        .inline(.init(entries: ["advantage against ", .entries(.init(entries: ["humanoids"]))])),
        .hr,
    ])
    func `isText is false for an entry that is not text`(entry: Entry) {
        #expect(!entry.isText)
    }
}
