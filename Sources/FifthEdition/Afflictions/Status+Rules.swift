//
//  Status+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

public extension Status {
    /// Rules for a status, as published in a source book.
    ///
    /// A status is a game state that is not formally a condition, such as being surprised or concentrating.
    ///
    /// ## Parsing
    /// The collection of rules for statuses in the 5etools data is obtained by parsing ``ConditionsAndDiseases`` and
    /// iterating the ``ConditionsAndDiseases/statuses`` collection.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Rules: Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the status.
        public var name: String

        /// Other names the status is known by.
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

        /// Sources that reference the status.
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

        /// Color to show the status in, as the three or six hexadecimal digits of an HTML color such as `ff00ff`.
        ///
        /// For homebrew use only.
        public var color: String?

        /// Whether there is lore about the status.
        public var hasFluff: Bool = false

        /// Whether there are images of the status.
        public var hasFluffImages: Bool = false
    }
}

extension Status.Rules: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .status
}

extension Status.Rules: EditionStoring {}

extension Status.Rules: FluffProviding {
    /// Kind of content that the fluff of a status is.
    public static let fluffEntity: Entity = .statusFluff
}
