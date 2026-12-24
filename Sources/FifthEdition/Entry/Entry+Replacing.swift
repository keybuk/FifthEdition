//
//  Entry+Replacing.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Entry {
    /// Returns the entry with some text replaced wherever it appears in it, including within markup.
    /// - Parameters:
    ///   - text: Text to replace.
    ///   - replacement: Text to put in its place.
    /// - Returns: The entry with the text replaced.
    func replacing(_ text: String, with replacement: String) -> Self {
        // Neither can fail, because the pattern is escaped and only variables have values that can be missing.
        guard let pattern = try? Pattern(NSRegularExpression.escapedPattern(for: text)) else { return self }

        let change = Replacement(
            pattern,
            replacement: replacement.replacing("$", with: "$$"),
            isTagInsensitive: true,
        )
        return (try? applying(TextChange.replace(change, in: Set(TextProperty.allCases)))) ?? self
    }
}
