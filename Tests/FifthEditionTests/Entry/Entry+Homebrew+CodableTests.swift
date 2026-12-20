//
//  Entry+Homebrew+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryHomebrewCodableTests {
    @Test
    func `Homebrew entry`() throws {
        try testCodable(
            json: """
            {
                "type": "homebrew",
                "entries": ["New text."],
                "movedTo": "Elsewhere.",
                "oldEntries": ["Old text."]
            }
            """,
            value: Entry.homebrew(.init(entries: ["New text."], movedTo: "Elsewhere.", oldEntries: ["Old text."])),
        )
    }
}
