//
//  Item+Armor.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Item {
    /// How armor or a shield protects its wearer.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Armor: Equatable, Hashable, Sendable {
        /// Armor Class that the armor gives, or for a shield, the bonus to it, or `nil` when no number says it.
        public var armorClass: Int?

        /// What the armor gives besides ``armorClass``, or in place of it when no number says it.
        ///
        /// For homebrew use only.
        public var special: String?

        /// Category of the armor, or `nil` when it isn't given.
        ///
        /// The type of an item gives this, except when a ``MagicVariant`` changes the type of armor, as it does for
        /// barding.
        public var category: ArmorCategory?

        /// How much of the wearer's Dexterity modifier adds to ``armorClass``, or `nil` for the usual for
        /// ``category``.
        public var dexterity: DexterityBonus?

        /// Whether the wearer has disadvantage on Dexterity (Stealth) checks.
        public var hasStealthDisadvantage: Bool = false

        /// Strength that a character needs in order to wear the armor without being slowed, or `nil` when any will
        /// do.
        public var strength: Int?
    }
}

public extension Item.Armor {
    /// Whether anything says what Armor Class the armor gives.
    ///
    /// Homebrew may say only what an item needs of its wearer.
    var givesArmorClass: Bool {
        armorClass != nil || special != nil
    }

    /// How much of the wearer's Dexterity modifier adds to an Armor Class.
    enum DexterityBonus: Equatable, Hashable, Sendable {
        /// None of it.
        case nothing

        /// All of it, up to an amount.
        case maximum(Int)

        /// All of it.
        case unlimited
    }

    /// How much of the wearer's Dexterity modifier adds to ``armorClass``.
    ///
    /// This is ``dexterity`` when it is given, and otherwise what the rules give for ``category``.
    var dexterityBonus: DexterityBonus {
        if let dexterity {
            return dexterity
        }

        return switch category {
        case .heavy, .shield: .nothing
        case .medium: .maximum(2)
        case .light, nil: .unlimited
        }
    }
}
