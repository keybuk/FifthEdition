//
//  Disease+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

public extension Disease {
    /// Rules for a disease, as published in a source book.
    ///
    /// ## Parsing
    /// The collection of rules for diseases in the 5etools data is obtained by parsing ``ConditionsAndDiseases`` and
    /// iterating the ``ConditionsAndDiseases/disease`` collection.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Rules: Equatable, Hashable, PublishedContent, Sendable {
        /// Name of the disease.
        public var name: String

        /// Other names the disease is known by.
        ///
        /// Used for searching.
        public var alias: Set<String> = []

        /// Rules text.
        public var entries: [Entry]

        /// Source identifier these rules come from.
        public var source: String

        /// Page number in ``source``.
        public var page: Page?

        /// Other sources that the rules come from.
        public var otherSources: Set<Source> = []

        /// Sources that reference the disease.
        public var referenceSources: Set<String> = []

        /// Where the rules are reprinted.
        public var reprintedAs: Set<Reprint> = []

        /// Whether additional descriptive content is available for the disease.
        public var hasFluff: Bool = false

        /// Whether images are available for the disease.
        public var hasFluffImages: Bool = false

        /// Whether these rules are present in SRD 5.1
        public var srd: Reference?

        /// Whether these rules are present in SRD 5.2
        public var srd52: Reference?

        /// Whether these rules are present in 5e/2014 Basic Rules.
        public var basicRules: Reference?

        /// Whether these rules are present in 5.5e/2024 Basic Rules
        public var basicRules2024: Reference?

        /// Type of disease.
        public var type: Disease.DiseaseType?
    }
}
