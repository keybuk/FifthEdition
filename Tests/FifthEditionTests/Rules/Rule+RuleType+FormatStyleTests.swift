//
//  Rule+RuleType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct RuleTypeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(Rule.RuleType, String)] = [
        (.core, "Core Rule"),
        (.optional, "Optional Rule"),
        (.variant, "Variant Rule"),
        (.variantOptional, "Variant Optional Rule"),
        (.variantVariant, "Variant Variant Rule"),
    ]

    @Test(arguments: expectedValues)
    func `ruleType formats type`(type: Rule.RuleType, expected: String) {
        let formatter: Rule.RuleType.FormatStyle = .ruleType.locale(Self.locale)
        let formatted = formatter.format(type)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(type)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.ruleType == type)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Rule.RuleType.allCases.count == Self.expectedValues.count)
    }
}
