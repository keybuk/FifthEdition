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
    /// Strings, integers, and ingredients, inline entries and attacks made only of those are text. Inline markup in the
    /// strings is parsed as by ``MarkupFormatStyle``, so each tag is replaced by its display text, with attributes
    /// recording what the tag meant. The amounts of an ingredient fill in the variables of its text.
    ///
    /// - Parameters:
    ///   - entry: Entry to format.
    ///   - locale: Locale to use for the display text of tags, and for numbers.
    /// - Returns: `nil` if the entry is not text, such as a list or a table.
    init?(entry: Entry, locale: Locale = .autoupdatingCurrent) {
        self.init(entry: entry, of: nil, locale: locale)
    }
}

private extension AttributedString {
    /// Creates an attributed string from an entry that is text, which may be within an ingredient.
    /// - Parameters:
    ///   - entry: Entry to format.
    ///   - ingredient: Ingredient whose amounts fill in the variables of the text, or `nil` to leave them as written.
    ///   - locale: Locale to use for the display text of tags, and for numbers.
    /// - Returns: `nil` if the entry is not text, such as a list or a table.
    init?(entry: Entry, of ingredient: Entry.Ingredient?, locale: Locale) {
        switch entry {
        case let .string(string):
            let parser = MarkupParser(locale: locale, ingredient: ingredient)
            self = (try? parser.parse(string, attributes: AttributeContainer())) ?? AttributedString(string)
        case let .integer(integer):
            self.init(integer.formatted(.number.grouping(.never).locale(locale)))
        case let .attack(attack):
            self.init(entry: attack.text, of: ingredient, locale: locale)
        case let .ingredient(ingredient):
            self.init(entry: ingredient.entry, of: ingredient, locale: locale)
        case let .inline(block), let .inlineBlock(block):
            let texts = block.entries.compactMap { AttributedString(entry: $0, of: ingredient, locale: locale) }
            guard texts.count == block.entries.count else { return nil }
            self = texts.reduce(AttributedString(), +)
        default:
            return nil
        }
    }
}
