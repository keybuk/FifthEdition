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
    /// Strings, integers, bonuses, dice, links, and ingredients, inline entries and attacks made only of those are
    /// text. Inline markup in the strings is parsed as by ``MarkupFormatStyle``, so each tag is replaced by its display
    /// text, with attributes recording what the tag meant. The amounts of an ingredient fill in the variables of its
    /// text.
    ///
    /// Dice that can be rolled have the `roll` attribute, as the same dice have in inline markup.
    ///
    /// The text of a link has the standard `link` attribute when it opens an external URL, and the `reference`
    /// attribute when it opens a page within 5etools, as the same links have in inline markup.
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
            self.init(markup: string, attributes: AttributeContainer(), of: ingredient, locale: locale)
        case let .integer(integer):
            self.init(integer.formatted(.number.grouping(.never).locale(locale)))
        case let .bonus(bonus):
            self = bonus.formatted(.bonus.attributed.locale(locale))
        case let .bonusSpeed(bonus):
            self = bonus.formatted(.bonusSpeed.attributed.locale(locale))
        case let .dice(dice):
            if let toRoll = dice.toRoll {
                let roll: MarkupRoll? = if dice.rollable == true {
                    .dice(.dice(toRoll), name: dice.name)
                } else {
                    nil
                }
                self = toRoll.formatted(.dice(roll: roll).attributed.locale(locale))
            } else {
                self.init()
            }
        case let .link(link):
            var attributes = AttributeContainer()
            switch link.href {
            case let .external(url):
                attributes.link = url
            case let .internal(page):
                attributes[AttributeScopes.FifthEditionAttributes.ReferenceAttribute.self] = page.reference
            }
            self.init(markup: link.entry, attributes: attributes, of: ingredient, locale: locale)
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

    /// Creates an attributed string from a string containing markup, which is used as it is when it can't be parsed.
    /// - Parameters:
    ///   - markup: String containing markup.
    ///   - attributes: Attributes of the whole string, on top of which each tag adds its own.
    ///   - ingredient: Ingredient whose amounts fill in the variables of the text, or `nil` to leave them as written.
    ///   - locale: Locale to use for the display text of tags.
    init(markup: String, attributes: AttributeContainer, of ingredient: Entry.Ingredient?, locale: Locale) {
        let parser = MarkupParser(locale: locale, ingredient: ingredient)
        self = (try? parser.parse(markup, attributes: attributes)) ?? AttributedString(markup, attributes: attributes)
    }
}
