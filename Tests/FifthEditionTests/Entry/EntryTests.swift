//
//  EntryTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryOptionsTests {
    @Test
    func `sortedEntries orders options by name`() {
        let options = Entry.Options(entries: [
            .entries(.init(name: "Protection", entries: ["Third."])),
            .item(.init(name: "Defense", entry: "Second.")),
            .entries(.init(name: "Archery", entries: ["First."])),
        ])
        #expect(options.sortedEntries == [
            .entries(.init(name: "Archery", entries: ["First."])),
            .item(.init(name: "Defense", entry: "Second.")),
            .entries(.init(name: "Protection", entries: ["Third."])),
        ])
    }

    @Test
    func `sortedEntries places options without a name last`() {
        let options = Entry.Options(entries: [
            "First without a name.",
            .entries(.init(name: "Protection", entries: ["Named."])),
            "Second without a name.",
        ])
        #expect(options.sortedEntries == [
            .entries(.init(name: "Protection", entries: ["Named."])),
            "First without a name.",
            "Second without a name.",
        ])
    }

    @Test
    func `sortedEntries keeps the order of options with the same name`() {
        let options = Entry.Options(entries: [
            .entries(.init(name: "Archery", entries: ["First."])),
            .entries(.init(name: "Archery", entries: ["Second."])),
        ])
        #expect(options.sortedEntries == options.entries)
    }
}

struct EntryStringInterpolationTests {
    @Test
    func `init(stringInterpolation:) sets string`() {
        let name = "goblin"
        let entry: Entry = "The \(name) makes {@dice \(2)d6} attacks."
        #expect(entry == .string("The goblin makes {@dice 2d6} attacks."))
    }
}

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

struct MediaHrefStringTests {
    @Test
    func `description for path`() {
        #expect(String(describing: MediaHref.path("image/test.webp")) == "image/test.webp")
    }

    @Test
    func `description for url`() throws {
        let url = try #require(URL(string: "https://netsplit.com/materialplane/"))
        #expect(String(describing: MediaHref.url(url)) == url.absoluteString)
    }
}
