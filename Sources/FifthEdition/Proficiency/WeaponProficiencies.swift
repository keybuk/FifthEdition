//
//  WeaponProficiencies.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Weapon proficiencies given by a species, background, feat, or class.
///
/// Where the player chooses between different sets of proficiencies there is a value for each of them.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct WeaponProficiencies: Equatable, Hashable, Sendable {
    /// Weapons that proficiency is given with.
    @Init(label: "_")
    public var weapons: Set<WeaponProficiency> = []

    /// Weapons that the player chooses.
    public var choice: Choice?
}

public extension WeaponProficiencies {
    /// Choice of weapons.
    @MemberwiseInit(.public)
    struct Choice: Equatable, Hashable, Sendable {
        /// Filter that the weapons to choose from match.
        public var filter: String

        /// Number of weapons to choose.
        public var count: Int = 1
    }
}
