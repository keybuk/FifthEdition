//
//  ItemType+AdditionalRules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension ItemType {
    /// Text from another source to add to every item of a type.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct AdditionalRules: Equatable, Hashable, Sendable {
        /// Name of the type.
        public var name: String

        /// Source identifier the text comes from.
        public var source: String

        /// Type of item that the text is about.
        public var appliesTo: Sourced<ItemType>

        /// Text to add to that of every item of the type.
        public var entries: [Entry] = []
    }
}

extension ItemType.AdditionalRules: CodableContent {
    /// Kind of content that this is.
    public static let entity: Entity = .itemTypeAdditionalEntries
}
