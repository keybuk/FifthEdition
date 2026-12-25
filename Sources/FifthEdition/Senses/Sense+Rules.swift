//
//  Sense+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

public extension Sense {
    /// Rules for a sense, as published in a source book.
    ///
    /// ## Parsing
    /// The collection of rules for senses in the 5etools data is obtained by parsing ``Senses`` and iterating the
    /// ``Senses/sense`` collection.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Rules: Equatable, Hashable, Sendable {
        /// Kind of content that this is.
        public static let entity: Entity = .sense

        // MARK: Name

        /// Name of the sense.
        public var name: String

        // MARK: Source

        /// Source identifier these rules come from.
        public var source: String

        /// Page number in ``source``.
        public var page: Page?

        /// Whether these rules are present in SRD 5.1
        public var srd: Reference?

        /// Whether these rules are present in SRD 5.2
        public var srd52: Reference?

        /// Whether these rules are present in 5e/2014 Basic Rules.
        public var basicRules: Reference?

        /// Whether these rules are present in 5.5e/2024 Basic Rules
        public var basicRules2024: Reference?

        /// Where the rules are reprinted.
        public var reprintedAs: Set<Reprint> = []

        // MARK: Entry

        /// Rules text.
        public var entries: [Entry]
    }
}

extension Sense.Rules: PublishedContent {}
