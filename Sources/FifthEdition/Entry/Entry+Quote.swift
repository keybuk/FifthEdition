//
//  Entry+Quote.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit
import RawRepresentableOptions

public extension Entry {
    /// Quotation.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Quote: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Quoted text.
        public var entries: [Entry]

        /// People to whom the quote is attributed.
        ///
        /// Each may contain inline markup, see <doc:Markup>.
        public var by: [String] = []

        /// Work the quote is taken from.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var from: String?

        /// Whether the automatically-inserted quotation marks should be skipped.
        public var skipMarks: Bool?

        /// Whether the quote should not be rendered in italics.
        public var skipItalics: Bool?

        /// Style of the quote.
        public var style: Style?
    }
}

extension Entry.Quote: Entry.Common {}

public extension Entry.Quote {
    /// Style of a quote.
    @RawRepresentableOptions
    struct Style: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Quote pulled out of the text around it, centered, and in larger type.
        @Option("quote-pull") public static var pull: Self
    }
}
