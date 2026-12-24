//
//  Item+Attunement+Attuner.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item.Attunement {
    /// Character who can attune to an item, who has every property that is given.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Attuner: Equatable, Hashable, Sendable {
        /// Alignment of the character.
        public var alignments: Creature.Alignments?

        /// Background of the character.
        public var background: UID?

        /// Class of the character.
        public var characterClass: UID?

        /// Type of creature that the character is.
        public var creatureType: CreatureType?

        /// Whether the character must have psionic ability.
        public var isPsionic: Bool = false

        /// Whether the character must be able to cast spells.
        public var isSpellcaster: Bool = false

        /// Language that the character speaks.
        public var language: Language?

        /// Lowest ability scores that the character can have.
        public var minimumAbilityScores: [Ability: Int] = [:]

        /// Size of the character.
        public var size: Size?

        /// Skill that the character is proficient in.
        public var skill: Skill?

        /// Species of the character.
        public var species: UID?
    }
}
