//
//  AttributedString+Case.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation

extension AttributedString {
    /// A copy of the string with the first letter of each word changed to uppercase, and the rest to lowercase,
    /// keeping the attributes of the text.
    var capitalized: AttributedString {
        changingCase(to: String(characters).capitalized)
    }

    /// Returns a copy of the string with each letter changed to lowercase, keeping the attributes of the text.
    func lowercased() -> AttributedString {
        changingCase(to: String(characters).lowercased())
    }

    /// Returns the attributes of each run of the string applied to the same characters of another string.
    ///
    /// Runs are matched by their offsets in characters, so where changing the case of a character changes the number
    /// of characters, the attributes of the runs that follow apply to different characters than before.
    ///
    /// - Parameter string: Text of the string after its case is changed.
    /// - Returns: Attributed string with the given text, and the attributes of this string.
    private func changingCase(to string: String) -> AttributedString {
        runs.reduce(into: AttributedString(string)) { attributed, run in
            let count = attributed.characters.count
            let lowerOffset = min(characters.distance(from: startIndex, to: run.range.lowerBound), count)
            let upperOffset = min(characters.distance(from: startIndex, to: run.range.upperBound), count)

            let lowerBound = attributed.characters.index(attributed.startIndex, offsetBy: lowerOffset)
            let upperBound = attributed.characters.index(attributed.startIndex, offsetBy: upperOffset)
            attributed[lowerBound..<upperBound].setAttributes(run.attributes)
        }
    }
}
