//
//  DeityTitleFormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeityTitleFormatStyleTests {
    static let expectedValues: [(String, String)] = [
        ("God of justice", "God of Justice"),
        ("Goddess of agriculture and fertility", "Goddess of Agriculture and Fertility"),
        ("the Leg Breaker", "The Leg Breaker"),
        ("He Who Watches", "He Who Watches"),
    ]

    @Test(arguments: expectedValues)
    func `deityTitle formats title`(title: String, expected: String) {
        let formatted = title.formatted(.deityTitle)
        #expect(formatted == expected)

        let attributed = title.formatted(.deityTitle.attributed)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.deityTitle == title)
    }
}
