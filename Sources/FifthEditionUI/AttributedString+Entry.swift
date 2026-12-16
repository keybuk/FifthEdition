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
        switch entry {
        case let .string(string):
            self = style.resolve(MarkupFormatStyle(locale: locale).attributed.format(string))
        case let .integer(integer):
            self.init(integer.formatted(.number.grouping(.never).locale(locale)))
        case let .inline(block), let .inlineBlock(block):
            var result = AttributedString()
            for entry in block.entries {
                guard let text = AttributedString(entry: entry, style: style, locale: locale) else { return nil }
                result += text
            }
            self = result
        default:
            return nil
        }
    }
}
