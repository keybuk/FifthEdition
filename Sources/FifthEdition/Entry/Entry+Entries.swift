//
//  Entry+Entries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Entries with an optional heading.
    ///
    /// Used by ``Entry/section(_:)``, ``Entry/entries(_:)``, ``Entry/inline(_:)``, ``Entry/inlineBlock(_:)``,
    /// ``Entry/inset(_:)``, ``Entry/insetReadaloud(_:)``, ``Entry/variant(_:)``, ``Entry/variantInner(_:)``,
    /// ``Entry/variantSub(_:)``, and ``Entry/actions(_:)``.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Entries: Equatable, Hashable, Sendable {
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

        /// Child entries.
        public var entries: [Entry]

        /// Alternative names for the heading.
        public var alias: [String] = []

        /// Rendering style.
        public var style: String?
    }
}

extension Entry.Entries: Entry.Common {}
