//
//  Entry+Options+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryOptionsCodableTests {
    @Test
    func `Options entry`() throws {
        try testCodable(
            json: """
            {
                "type": "options",
                "count": 2,
                "style": "list-hang",
                "entries": ["One", "Two", "Three"]
            }
            """,
            value: Entry.options(.init(count: 2, style: .hang, entries: ["One", "Two", "Three"])),
        )
    }
}
