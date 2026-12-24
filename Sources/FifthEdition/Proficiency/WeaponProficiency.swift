//
//  WeaponProficiency.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Weapon that a creature may have proficiency with.
public enum WeaponProficiency: Equatable, Hashable, Sendable {
    /// Every weapon in a category.
    case category(WeaponCategory)

    /// Every firearm.
    case firearms

    /// Improvised weapons, such as a chair.
    case improvised

    /// Every weapon that matches a filter.
    case matching(filter: String)

    /// Particular weapon.
    case weapon(UID)
}
