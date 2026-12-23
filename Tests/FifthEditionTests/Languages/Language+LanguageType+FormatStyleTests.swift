//
//  Language+LanguageType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct LanguageTypeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(Language.LanguageType, String)] = [
        (.exotic, "Exotic language"),
        (.rare, "Rare language"),
        (.secret, "Secret language"),
        (.standard, "Standard language"),
    ]

    @Test(arguments: expectedValues)
    func `languageType formats type`(type: Language.LanguageType, expected: String) {
        let formatter: Language.LanguageType.FormatStyle = .languageType.locale(Self.locale)
        let formatted = formatter.format(type)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(type)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.languageType == type)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Language.LanguageType.allCases.count == Self.expectedValues.count)
    }
}
