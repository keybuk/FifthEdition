//
//  Entry+Dice.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Dice roll.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Dice: Equatable, Hashable, Sendable {
        /// Dice to roll.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Roll: Codable, Equatable, Hashable, Sendable {
            // The 5etools schema warns that its "modifier" and "hideModifier" are unused.

            /// Number of dice.
            public var number: Int

            /// Number of faces on each die.
            public var faces: Int

            /// Modifier added to the roll.
            public var modifier: Int?

            /// Whether the modifier is hidden.
            public var hideModifier: Bool?
        }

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

        /// Dice to roll.
        public var toRoll: [Roll] = []

        /// Whether the dice can be rolled.
        public var rollable: Bool?
    }
}

extension Entry.Dice: Entry.Common {}
