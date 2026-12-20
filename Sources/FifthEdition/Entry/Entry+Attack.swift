//
//  Entry+Attack.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Attack.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Attack: Equatable, Hashable, Sendable {
        /// Kind of attack.
        public enum AttackType: String, Codable, Sendable {
            /// Melee weapon attack.
            case melee = "MW"

            /// Ranged weapon attack.
            case ranged = "RW"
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

        /// Kind of attack.
        public var attackType: AttackType

        /// Description of the attack roll.
        public var attackEntries: [Entry]

        /// Description of the effect on a hit.
        public var hitEntries: [Entry]
    }
}

extension Entry.Attack: Entry.Common {}
