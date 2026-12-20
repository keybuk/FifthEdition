//
//  Entry+Quote+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryQuoteCodableTests {
    @Test
    func `Quote entry`() throws {
        try testCodable(
            json: """
            {
                "type": "quote",
                "entries": ["I came, I saw."],
                "by": "Julius",
                "from": "Gallic Wars",
                "skipMarks": true,
                "skipItalics": false,
                "style": "quote-pull"
            }
            """,
            value: Entry.quote(.init(
                entries: ["I came, I saw."],
                by: ["Julius"],
                from: "Gallic Wars",
                skipMarks: true,
                skipItalics: false,
                style: "quote-pull",
            )),
        )
    }

    @Test
    func `Quote entry with multiple authors`() throws {
        try testCodable(
            json: """
            {
                "type": "quote",
                "entries": ["Hello."],
                "by": ["Alice", "Bob"]
            }
            """,
            value: Entry.quote(.init(entries: ["Hello."], by: ["Alice", "Bob"])),
        )
    }
}
