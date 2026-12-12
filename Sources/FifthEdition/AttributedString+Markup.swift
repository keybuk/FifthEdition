//
//  AttributedString+Markup.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/12/26.
//

import Foundation

public extension AttributedString {
    /// Creates an attributed string by parsing inline `{@tag ...}` markup.
    ///
    /// Strings in 5etools data may contain inline markup, described by the data's `renderdemo.json`. Each tag is
    /// replaced by its display text, with attributes from ``AttributeScopes/FifthEditionAttributes`` recording what
    /// the tag meant. Tags may be nested, in which case the attributes of the outer tag also apply to the text of
    /// the inner tag.
    ///
    /// - Parameters:
    ///   - markup: String containing markup.
    ///   - locale: Locale of the text generated for tags.
    /// - Throws: ``MarkupError/unknownTag(_:)`` if the markup uses a tag that is not known.
    init(markup: String, locale: Locale = .autoupdatingCurrent) throws {
        self = try MarkupParser(locale: locale).parse(markup, attributes: AttributeContainer())
    }
}
