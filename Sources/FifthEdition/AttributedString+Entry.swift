//
//  AttributedString+Entry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import Foundation

public extension AttributedString {
    /// Creates an attributed string from an entry that is text.
    ///
    /// Strings, integers, and inline entries made only of those are text. Inline markup in the strings is parsed
    /// as by ``MarkupFormatStyle``, so each tag is replaced by its display text, with attributes recording what the
    /// tag meant.
    ///
    /// - Parameters:
    ///   - entry: Entry to format.
    ///   - locale: Locale to use for the display text of tags, and for numbers.
    /// - Returns: `nil` if the entry is not text, such as a list or a table.
    init?(entry: Entry, locale: Locale = .autoupdatingCurrent) {
        switch entry {
        case let .string(string):
            self = MarkupFormatStyle(locale: locale).attributed.format(string)
        case let .integer(integer):
            self.init(integer.formatted(.number.grouping(.never).locale(locale)))
        case let .inline(block), let .inlineBlock(block):
            var result = AttributedString()
            for entry in block.entries {
                guard let text = AttributedString(entry: entry, locale: locale) else { return nil }
                result += text
            }
            self = result
        default:
            return nil
        }
    }
}
