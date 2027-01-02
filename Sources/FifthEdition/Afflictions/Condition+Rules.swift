//
//  Condition+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

public extension Condition {
    /// Rules for a condition, as published in a source book.
    ///
    /// ## Parsing
    /// The collection of rules for conditions in the 5etools data is obtained by parsing ``ConditionsAndDiseases`` and
    /// iterating the ``ConditionsAndDiseases/conditions`` collection.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Rules: Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the condition.
        public var name: String

        /// Other names the condition is known by.
        ///
        /// Used for searching.
        public var alias: Set<String> = []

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

        /// Other sources that the rules come from.
        public var otherSources: Set<Citation> = []

        /// Sources that reference the condition.
        public var referenceSources: Set<String> = []

        /// Where the rules are reprinted.
        public var reprintedAs: Set<Reprint> = []

        /// Edition that ``edition`` was set to, or `nil` when it is inferred.
        @Init(.public, label: "edition")
        var _edition: Edition?

        // MARK: Entry

        /// Rules text.
        public var entries: [Entry]

        // MARK: Media

        /// Color to show the condition in, as the three or six hexadecimal digits of an HTML color such as `ff00ff`.
        ///
        /// For homebrew use only.
        public var color: String?

        /// Whether there is lore about the condition.
        public var hasFluff: Bool = false

        /// Whether there are images of the condition.
        public var hasFluffImages: Bool = false
    }
}

extension Condition.Rules: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .condition
}

extension Condition.Rules: EditionStoring {}

extension Condition.Rules: FluffProviding {
    /// Kind of content that the fluff of a condition is.
    public static let fluffEntity: Entity = .conditionFluff
}
