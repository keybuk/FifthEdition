//
//  Entry+ListTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryListStyleTests {
    static let expectedValues: [(Entry.List.Style, String)] = [
        (.caption, "list-caption"),
        (.decimal, "list-decimal"),
        (.hang, "list-hang"),
        (.hangNoTitle, "list-hang-notitle"),
        (.hangSubtrait, "list-hang-subtrait"),
        (.lowerRoman, "list-lower-roman"),
        (.name, "list-name"),
        (.noBullets, "list-no-bullets"),
        (.upperRoman, "list-upper-roman"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(style: Entry.List.Style, rawValue: String) {
        #expect(style.rawValue == rawValue)
        #expect(Entry.List.Style(rawValue: rawValue) == style)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Entry.List.Style.allCases.count == Self.expectedValues.count)
    }

    @Test(arguments: Entry.List.Style.allCases)
    func `Encoded as raw value`(style: Entry.List.Style) throws {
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
            "list-SpideySense"
            """,
            value: Entry.List.Style(rawValue: "list-SpideySense"),
        )
    }
}
