//
//  ItemProperty+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension ItemProperty {
    /// Rules for a property of an item, as published in a source book.
    ///
    /// ## Parsing
    /// The collection of rules for properties of items in the 5etools data is obtained by parsing ``BaseItems`` and
    /// iterating the ``BaseItems/properties`` collection.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Rules: Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the property of an item.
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

        /// Property that the rules are for.
        public var property: ItemProperty

        /// How the property is printed, with the names of the amounts that it needs in double braces.
        public var template: String?

        // MARK: Entry

        /// Rules text, which is empty when the property has none.
        ///
        /// The text may stand for a value of the item, such as `{{item.reach}}` for its ``Item/reach``, which
        /// ``Item/printedEntries(using:edition:locale:)`` fills in.
        public var entries: [Entry] = []
    }
}

extension ItemProperty.Rules: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .itemProperty
}

extension ItemProperty.Rules: EditionStoring {}
