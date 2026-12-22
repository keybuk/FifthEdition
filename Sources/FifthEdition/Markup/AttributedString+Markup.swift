//
//  AttributedString+Markup.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/12/26.
//

import Foundation

public extension AttributedString {
    /// Creates an attributed string by parsing inline markup.
    ///
    /// Strings such as those of an ``Entry`` may contain inline markup, described in <doc:Markup>. Each tag is replaced
    /// by its display text, with attributes recording what the tag meant. Tags may be nested, in which case the
    /// attributes of the outer tag also apply to the text of the inner tag.
    ///
    /// - Parameters:
    ///   - markup: String containing markup.
    ///   - locale: Locale of the text generated for tags.
    /// - Throws: ``MarkupError`` if the markup uses a tag that is not known, or gives a tag a value that is not valid.
    init(markup: String, locale: Locale = .autoupdatingCurrent) throws(MarkupError) {
        self = try MarkupParser(locale: locale).parse(markup, attributes: AttributeContainer())
    }
}
