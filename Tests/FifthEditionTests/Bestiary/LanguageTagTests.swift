//
//  LanguageTagTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Testing
@testable import FifthEdition

struct LanguageTagCodableTests {
    @Test(arguments: LanguageTag.allCases)
    func `Language tag`(languageTag: LanguageTag) throws {
        try testCodable(
            json: """
            "\(languageTag.rawValue)"
            """,
            value: languageTag,
        )
    }
}
