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

    /// A copy of the string with its first letter changed to uppercase, and the rest left as it is, keeping the
    /// attributes of the text.
    var sentenceCased: AttributedString {
        let string = String(characters)
        return changingCase(to: string.prefix(1).uppercased() + string.dropFirst())
    }

    /// A copy of the string with the first letter of each word changed to uppercase, except for short words such as
    /// "of" that aren't at the start, and the rest to lowercase, keeping the attributes of the text.
    var titleCased: AttributedString {
        // Words that the books leave in lowercase in the names of spells, feats, and other content.
        let minorWords: Set = [
            "a",
            "among",
            "an",
            "and",
            "as",
            "at",
            "between",
            "beyond",
            "but",
            "by",
            "for",
            "from",
            "in",
            "into",
            "near",
            "nor",
            "of",
            "on",
            "onto",
            "or",
            "over",
            "per",
            "the",
            "to",
            "with",
        ]

        // Capitalization of English game term not localized.
        let words = String(characters).capitalized.split(separator: " ", omittingEmptySubsequences: false)
        return changingCase(to: words
            .enumerated()
            .map { index, word in
                let lowercased = word.lowercased()
                return if index > 0, minorWords.contains(lowercased) { lowercased } else { String(word) }
            }
            .joined(separator: " "))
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
