//
//  Entry+Wrapper+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryWrapperCodableTests {
    @Test
    func `Wrapper entries`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "wrapper",
                    "wrapped": "Text.",
                    "source": "PHB"
                },
                {
                    "type": "wrapper",
                    "wrappeds": ["One.", "Two."]
                }
            ]
            """,
            value: [
                Entry.wrapper(.init(source: "PHB", wrapped: "Text.")),
                Entry.wrapper(.init(wrappeds: ["One.", "Two."])),
            ],
        )
    }
}
