//
//  ItemMastery+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension ItemMastery {
    /// Rules for a mastery property, as published in a source book.
    ///
    /// ## Parsing
    /// The collection of rules for mastery properties in the 5etools data is obtained by parsing ``BaseItems`` and
    /// iterating the ``BaseItems/mastery`` collection.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Rules: Equatable, Hashable, Sendable {
        /// Kind of content that this is.
        public static let entity: Entity = .itemMastery

        // MARK: Name

        /// Name of the mastery property.
        public var name: String

        // MARK: Source

        /// Source identifier these rules come from.
        public var source: String

        /// Page number in ``source``.
        public var page: Page?

        /// Whether these rules are present in SRD 5.1.
        public var srd: Reference?

        /// Whether these rules are present in SRD 5.2.
        public var srd52: Reference?

        /// Whether these rules are present in 5e/2014 Basic Rules.
        public var basicRules: Reference?

        /// Whether these rules are present in 5.5e/2024 Basic Rules.
        public var basicRules2024: Reference?

        /// Where the rules are reprinted.
        public var reprintedAs: Set<Reprint> = []

        // MARK: Entry

        /// Rules text.
        public var entries: [Entry] = []
    }
}

extension ItemMastery.Rules: PublishedContent {}
