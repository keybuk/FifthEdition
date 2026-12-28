//
//  CorpusTextTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct CorpusTextCodableTests {
    @Test
    func `Text of a book`() throws {
        try testCodable(
            json: """
            {
                "id": "PGtE",
                "source": "PGtE",
                "data": [
                    {
                        "type": "section",
                        "name": "Web-Slinging",
                        "entries": ["Thwip."]
                    }
                ]
            }
            """,
            value: CorpusText(id: "PGtE",
                              source: "PGtE",
                              entries: [.section(.init(name: "Web-Slinging", entries: ["Thwip."]))]),
        )
    }
}
