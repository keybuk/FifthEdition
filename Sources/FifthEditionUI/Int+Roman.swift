//
//  Int+Roman.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/17/26.
//

extension Int {
    /// Roman numeral for the number, in uppercase.
    ///
    /// Numbers that have no Roman numeral are written in digits.
    var romanNumeral: String {
        if !(1..<4000).contains(self) {
            return "\(self)"
        }

        let numerals = [
            (1000, "M"),
            (900, "CM"),
            (500, "D"),
            (400, "CD"),
            (100, "C"),
            (90, "XC"),
            (50, "L"),
            (40, "XL"),
            (10, "X"),
            (9, "IX"),
            (5, "V"),
            (4, "IV"),
            (1, "I"),
        ]
        return numerals.reduce(into: (text: "", remainder: self)) { result, numeral in
            let count = result.remainder / numeral.0
            result.text += String(repeating: numeral.1, count: count)
            result.remainder -= count * numeral.0
        }.text
    }
}
