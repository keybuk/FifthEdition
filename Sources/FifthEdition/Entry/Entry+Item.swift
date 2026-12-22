//
//  Entry+Item.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// List item, used by ``Entry/item(_:)`` and ``Entry/itemSub(_:)``.
    ///
    /// Exactly one of ``entry`` or ``entries`` should be present.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Item: Equatable, Hashable, Sendable {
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

        /// Single item content.
        public var entry: Entry?

        /// Multiple item contents.
        public var entries: [Entry] = []

        /// Rendering style.
        public var style: String?

        /// Whether a period follows the name; `false` omits it.
        public var nameDot: Bool?
    }
}

extension Entry.Item: Entry.Common {}
