//
//  Entry+TableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Testing
@testable import FifthEdition

struct EntryTableRowStyleTests {
    static let expectedValues: [(Entry.Table.Row.Style, String)] = [
        (.indentFirst, "row-indent-first"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(style: Entry.Table.Row.Style, rawValue: String) {
        #expect(style.rawValue == rawValue)
        #expect(Entry.Table.Row.Style(rawValue: rawValue) == style)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Entry.Table.Row.Style.allCases.count == Self.expectedValues.count)
    }

    @Test(arguments: Entry.Table.Row.Style.allCases)
    func `Encoded as raw value`(style: Entry.Table.Row.Style) throws {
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
            "row-SpideySense"
            """,
            value: Entry.Table.Row.Style(rawValue: "row-SpideySense"),
        )
    }
}
