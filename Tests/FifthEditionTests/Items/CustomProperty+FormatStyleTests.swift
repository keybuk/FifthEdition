//
//  CustomProperty+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CustomPropertyFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(CustomProperty, String)] = [
        (true, "Yes"),
        (false, "No"),
        (1234, "1,234"),
        (0.5, "0.5"),
        ("{@creature Spider|MM} or {@b wolf}", "Spider or wolf"),
        ("", ""),
    ]

    @Test(arguments: expectedValues)
    func `customProperty formats value`(customProperty: CustomProperty, expected: String) {
        let formatted = customProperty.formatted(.customProperty.locale(Self.locale))
        #expect(formatted == expected)

        let attributed = customProperty.formatted(.customProperty.attributed.locale(Self.locale))
        #expect(String(attributed.characters) == formatted)
    }

    @Test
    func `customProperty keeps the markup of text`() {
        let attributed = CustomProperty.string("{@creature Spider|MM}").formatted(.customProperty.attributed)
        #expect(attributed.reference == .content(.creature, name: "Spider", source: "MM"))
        #expect(attributed.customProperty == .string("{@creature Spider|MM}"))
    }
}
