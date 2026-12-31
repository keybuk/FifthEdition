//
//  Action+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import MemberwiseInit

public extension Action {
    /// Rules for an action, as published in a source book.
    ///
    /// ## Parsing
    /// The collection of rules for actions in the 5etools data is obtained by parsing ``Actions`` and iterating the
    /// ``Actions/actions`` collection.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Rules: Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the action.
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

        /// Edition that ``edition`` was set to, or `nil` when it is inferred.
        @Init(.public, label: "edition")
        var _edition: Edition?

        // MARK: Stats

        /// Optional rule that adds the action to the game, or `nil` when it is always part of it.
        public var optionalRule: UID?

        /// Other actions to read about with this one, in the order the source gives them.
        public var seeAlso: [UID] = []

        /// Times that the action can take, such as an action or a reaction.
        public var time: Set<ActivationTime> = []

        // MARK: Entry

        /// Rules text.
        public var entries: [Entry]
    }
}

extension Action.Rules: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .action
}

extension Action.Rules: EditionStoring {}
