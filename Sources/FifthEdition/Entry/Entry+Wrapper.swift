//
//  Entry+Wrapper.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Wrapper around one or more entries.
    ///
    /// Exactly one of ``wrapped`` or ``wrappeds`` should be present.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Wrapper: Equatable, Hashable, Sendable {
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

        /// Single wrapped entry.
        public var wrapped: Entry?

        /// Multiple wrapped entries.
        public var wrappeds: [Entry] = []
    }
}

extension Entry.Wrapper: Entry.Common {}
