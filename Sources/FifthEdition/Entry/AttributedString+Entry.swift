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
    /// Strings, integers, and inline entries and attacks made only of those are text. Inline markup in the strings is
    /// parsed as by ``MarkupFormatStyle``, so each tag is replaced by its display text, with attributes recording what
    /// the tag meant.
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
        case let .attack(attack):
            self.init(entry: attack.text, locale: locale)
        case let .inline(block), let .inlineBlock(block):
            let texts = block.entries.compactMap { AttributedString(entry: $0, locale: locale) }
            guard texts.count == block.entries.count else { return nil }
            self = texts.reduce(AttributedString(), +)
        default:
            return nil
        }
    }
}
