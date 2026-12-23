//
//  Entry+QuoteTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Testing
@testable import FifthEdition

struct EntryQuoteStyleTests {
    static let expectedValues: [(Entry.Quote.Style, String)] = [
        (.pull, "quote-pull"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(style: Entry.Quote.Style, rawValue: String) {
        #expect(style.rawValue == rawValue)
        #expect(Entry.Quote.Style(rawValue: rawValue) == style)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Entry.Quote.Style.allCases.count == Self.expectedValues.count)
    }

    @Test(arguments: Entry.Quote.Style.allCases)
    func `Encoded as raw value`(style: Entry.Quote.Style) throws {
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
            "quote-SpideySense"
            """,
            value: Entry.Quote.Style(rawValue: "quote-SpideySense"),
        )
    }
}
