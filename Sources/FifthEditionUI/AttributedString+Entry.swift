//
//  AttributedString+Entry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/17/26.
//

import FifthEdition
import Foundation

extension AttributedString {
    /// Creates an attributed string from an entry that is displayed as text.
    ///
    /// Strings, integers, and inline entries made only of those are text. This is the text path of ``EntryView``,
    /// which a view calls directly to join the text of an entry with text of its own.
    ///
    /// - Parameters:
    ///   - entry: Entry to display.
    ///   - style: Markup style to display markup in.
    ///   - locale: Locale to use for the display text of tags, and for numbers.
    /// - Returns: `nil` if the entry is displayed by a view of its own.
    init?(entry: Entry, style: any MarkupStyle, locale: Locale) {
        guard let attributed = AttributedString(entry: entry, locale: locale) else { return nil }

        self = style.resolve(attributed)
    }
}
