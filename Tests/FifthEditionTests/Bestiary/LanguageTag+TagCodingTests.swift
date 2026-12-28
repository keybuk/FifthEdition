//
//  LanguageTag+TagCodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct LanguageTagTagCodingTests {
    @Test(arguments: LanguageTag.tags)
    func `Tagged language tags`(languageTag: LanguageTag, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: languageTag,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged language tags set`() throws {
        try testCodable(
            json: """
            [
                "LF",
                "TP"
            ]
            """,
            value: Set<LanguageTag>([
                .languagesKnownInLife,
                .telepathy,
            ]),
            configuration: .tag,
        )
    }
}
