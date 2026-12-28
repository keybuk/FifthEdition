//
//  Double+FractionTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DoubleFractionTests {
    @Test(arguments: [
        (0.5, "½"),
        (1.5, "1½"),
        (0.33, "⅓"),
        (0.333, "⅓"),
        (0.67, "⅔"),
        (0.167, "⅙"),
        (1.83, "1⅚"),
        (1000.25, "1,000¼"),
        (3, "3"),
        (0, "0"),
    ])
    func `Number with a fraction`(number: Double, expected: String) {
        #expect(number.formattedWithFraction(locale: Locale(identifier: "en_US")) == expected)
    }

    @Test
    func `Number whose fraction has no character`() {
        #expect(0.05.formattedWithFraction(locale: Locale(identifier: "en_US")) == nil)
    }

    @Test(arguments: [
        (0, "zero"),
        (3, "three"),
        (21, "twenty-one"),
        (0.5, "one-half"),
        (1.5, "one and one-half"),
        (2.67, "two and two-thirds"),
    ])
    func `Number in words`(number: Double, expected: String) {
        #expect(number.spelledOutWithFraction() == expected)
    }

    @Test
    func `Number whose fraction has no words`() {
        #expect(1.05.spelledOutWithFraction() == nil)
    }
}
