//
//  ItemType+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension ItemType {
    /// Rules for a type of item, as published in a source book.
    ///
    /// ## Parsing
    /// The collection of rules for types of item in the 5etools data is obtained by parsing ``BaseItems`` and
    /// iterating the ``BaseItems/types`` collection.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Rules: Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the type of item.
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

        /// Edition that ``edition`` was set to, or `nil` when it is inferred.
        @Init(.public, label: "edition")
        var _edition: Edition?

        // MARK: Stats

        /// Type of item that the rules are for.
        public var type: ItemType

        /// Type whose text this one shares, or `nil` when it has its own.
        public var copyOf: Sourced<ItemType>?

        // MARK: Entry

        /// Rules text, which is empty when the books say nothing about the type.
        ///
        /// The text may stand for a value of the item, such as `{{item.reach}}` for its ``Item/reach``, which
        /// ``Item/printedEntries(using:edition:locale:)`` fills in.
        public var entries: [Entry] = []
    }
}

extension ItemType.Rules: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .itemType
}

extension ItemType.Rules: EditionStoring {}
