//
//  Entry+EntriesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct EntryEntriesStyleTests {
    static let expectedValues: [(Entry.Entries.Style, String)] = [
        (.centered, "text-center"),
        (.comicSpeaker, "comic-speaker"),
        (.italic, "italic"),
        (.smallCaps, "small-caps"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(style: Entry.Entries.Style, rawValue: String) {
        #expect(style.rawValue == rawValue)
        #expect(Entry.Entries.Style(rawValue: rawValue) == style)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Entry.Entries.Style.allCases.count == Self.expectedValues.count)
    }

    @Test(arguments: Entry.Entries.Style.allCases)
    func `Encoded as raw value`(style: Entry.Entries.Style) throws {
        try testCodable(
            json: """
            "\(style.rawValue)"
            """,
            value: style,
        )
    }

    @Test
    func `Unknown style keeps its raw value`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: Entry.Entries.Style(rawValue: "SpideySense"),
        )
    }
}
