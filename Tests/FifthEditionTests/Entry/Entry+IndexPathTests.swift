//
//  Entry+IndexPathTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import Foundation
import Testing

struct EntryIndexPathTests {
    /// Chapter with a heading of each kind.
    static let chapter: Entry = .section(.init(name: "The Cellar", id: "000", entries: [
        "It is dark.",
        .entries(.init(name: "1. Barrels", id: "001", entries: [
            "There are twelve.",
            .entries(.init(name: "Treasure", id: "002", entries: ["There is none."])),
        ])),
        .entries(.init(id: "003", entries: [
            .entries(.init(id: "004", entries: ["No heading.", .hr])),
        ])),
        .inset(.init(name: "A Note", id: "005", entries: [
            .entries(.init(name: "Treasure", id: "006", entries: ["There is still none."])),
        ])),
        .entries(.init(name: "2. {@b Rats}", id: "007", entries: [
            .list(.init(items: [.item(.init(name: "Rat King", id: "008", entry: "He isn't in."))])),
            .table(.init(caption: "Rats", rows: [
                .cells([.entries(.init(name: "Big Rat", id: "009", entries: ["It squeaks."]))]),
            ])),
            .gallery(.init(images: [.init(id: "00a", href: .path("rat.webp"), title: "Map 1: Rats")])),
            .statblock(.init(name: "Giant Rat", source: "MM", tag: .creature)),
            .entries(.init(name: "Treasure", id: "00b", entries: ["12 cp."])),
        ])),
        .entries(.init(name: "Credits", id: "00c", entries: [
            .entries(.init(name: "Rats", id: "00d", entries: ["Themselves."])),
        ], style: .centered)),
        .statblock(.init(name: "The Cellar", source: "XYZ", tag: .hazard)),
    ]))

    @Test
    func `Entries of a section or block`() {
        #expect(Entry.section(.init(entries: ["One.", "Two."])).blockEntries == ["One.", "Two."])
        #expect(Entry.entries(.init(entries: ["One.", "Two."])).blockEntries == ["One.", "Two."])
    }

    @Test
    func `Other entries are displayed as a whole`() {
        #expect(Entry.string("One.").blockEntries.isEmpty)
        #expect(Entry.inset(.init(entries: ["One."])).blockEntries.isEmpty)
        #expect(Entry.list(.init(items: ["One."])).blockEntries.isEmpty)
        #expect(Entry.entries(.init(entries: ["One."], style: .centered)).blockEntries.isEmpty)
    }

    @Test
    func `Section by heading`() {
        #expect(Self.chapter.indexPath(ofSection: "The Cellar") == [])
        #expect(Self.chapter.indexPath(ofSection: "1. Barrels") == [1])
        #expect(Self.chapter.indexPath(ofSection: "Treasure") == [1, 1])
    }

    @Test
    func `Heading ignores case, markup, and surrounding space`() {
        #expect(Self.chapter.indexPath(ofSection: "2. rats ") == [4])
        #expect(Self.chapter.indexPath(ofSection: "1. {@i BARRELS}") == [1])
    }

    @Test
    func `Section by index`() {
        #expect(Self.chapter.indexPath(ofSection: "Treasure", index: 0) == [1, 1])
        #expect(Self.chapter.indexPath(ofSection: "Treasure", index: 1) == [3])
        #expect(Self.chapter.indexPath(ofSection: "Treasure", index: 2) == [4, 4])
    }

    @Test
    func `Missing section`() {
        #expect(Self.chapter.indexPath(ofSection: "Dragon") == nil)
        #expect(Self.chapter.indexPath(ofSection: "Treasure", index: 3) == nil)
        #expect(Self.chapter.indexPath(ofSection: "Treasure", index: -1) == nil)
    }

    @Test
    func `Heading within an entry displayed as a whole`() {
        #expect(Self.chapter.indexPath(ofSection: "A Note") == [3])
        #expect(Self.chapter.indexPath(ofSection: "Rat King") == [4, 0])
        #expect(Self.chapter.indexPath(ofSection: "Rats") == [4, 1])
        #expect(Self.chapter.indexPath(ofSection: "Rats", index: 1) == [5])
        #expect(Self.chapter.indexPath(ofSection: "Big Rat") == [4, 1])
        #expect(Self.chapter.indexPath(ofSection: "Map 1: Rats") == [4, 2])
    }

    @Test
    func `Stat block`() {
        #expect(Self.chapter.indexPath(ofSection: "Giant Rat") == [4, 3])
    }

    @Test
    func `Other headings come before that of a stat block`() {
        #expect(Self.chapter.indexPath(ofSection: "The Cellar", index: 0) == [])
        #expect(Self.chapter.indexPath(ofSection: "The Cellar", index: 1) == nil)
    }

    @Test
    func `Entry by identifier`() {
        #expect(Self.chapter.indexPath(ofEntryWithID: "000") == [])
        #expect(Self.chapter.indexPath(ofEntryWithID: "002") == [1, 1])
        #expect(Self.chapter.indexPath(ofEntryWithID: "006") == [3])
        #expect(Self.chapter.indexPath(ofEntryWithID: "008") == [4, 0])
        #expect(Self.chapter.indexPath(ofEntryWithID: "00a") == [4, 2])
        #expect(Self.chapter.indexPath(ofEntryWithID: "00d") == [5])
        #expect(Self.chapter.indexPath(ofEntryWithID: "fff") == nil)
    }

    @Test
    func `Block without a heading begins with its first entry`() {
        #expect(Self.chapter.indexPath(ofEntryWithID: "003") == [2, 0, 0])
        #expect(Self.chapter.indexPath(ofEntryWithID: "004") == [2, 0, 0])
    }
}
