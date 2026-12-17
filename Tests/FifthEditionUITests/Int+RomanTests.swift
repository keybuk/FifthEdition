//
//  Int+RomanTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/17/26.
//

import Testing
@testable import FifthEditionUI

struct IntRomanTests {
    @Test(arguments: [
        (1, "I"),
        (2, "II"),
        (3, "III"),
        (4, "IV"),
        (5, "V"),
        (9, "IX"),
        (14, "XIV"),
        (40, "XL"),
        (90, "XC"),
        (400, "CD"),
        (900, "CM"),
        (1994, "MCMXCIV"),
        (2026, "MMXXVI"),
        (3999, "MMMCMXCIX"),
    ])
    func `romanNumeral returns numeral`(number: Int, expected: String) {
        #expect(number.romanNumeral == expected)
    }

    @Test(arguments: [-1, 0, 4000])
    func `romanNumeral returns digits for number without a numeral`(number: Int) {
        #expect(number.romanNumeral == "\(number)")
    }
}
