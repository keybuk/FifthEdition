//
//  Text+Entry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

extension Text {
    /// Characters that end the name of an entry, such that its heading is not followed by a period.
    private static let headingTerminators: Set<Character> = [".", ",", "!", "?", ";", ":", "\""]

    /// Creates a text view from the name of an entry, as a heading that runs in to the text following it.
    ///
    /// The name is followed by a period, unless it already ends in punctuation.
    ///
    /// - Parameters:
    ///   - name: Name of the entry, which may contain inline markup.
    ///   - addsPeriod: Whether a period may follow the name.
    ///   - style: Markup style to display markup in.
    ///   - locale: Locale to use for the display text of tags.
    init(heading name: String, addsPeriod: Bool = true, style: any MarkupStyle, locale: Locale) {
        let heading = Text(markup: name, style: style, locale: locale)
        if !addsPeriod || name.last.map({ Self.headingTerminators.contains($0) }) ?? true {
            self = heading
            return
        }

        self = Text("\(heading).", bundle: .module)
    }

    /// Creates a text view from an entry that is displayed as text.
    ///
    /// - Parameters:
    ///   - entry: Entry to display.
    ///   - style: Markup style to display markup in.
    ///   - locale: Locale to use for the display text of tags, and for numbers.
    /// - Returns: `nil` if the entry is displayed by a view of its own.
    init?(entry: Entry, style: any MarkupStyle, locale: Locale) {
        guard let attributed = AttributedString(entry: entry, style: style, locale: locale) else { return nil }
        self.init(attributed)
    }
}
