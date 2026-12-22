//
//  Entry+AbilityFormula.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Ability-based formula, used by ``Entry/abilityDc(_:)`` and ``Entry/abilityAttackMod(_:)``.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct AbilityFormula: Equatable, Hashable, Sendable {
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

        /// Abilities the formula may use.
        ///
        /// Each is the abbreviation of an ability, such as "str" or "dex", or "spellcasting" for the spellcasting
        /// ability.
        public var attributes: [String]
    }
}

extension Entry.AbilityFormula: Entry.Common {}
