//
//  WeaponMasteries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import MemberwiseInit

/// Kinds of weapon whose mastery properties a species, background, feat, or feature lets a character use.
///
/// For example, one simple or martial weapon:
/// ```swift
/// let masteries = WeaponMasteries([.init(choice: .init(filter: "type=simple weapon;martial weapon"))])
/// ```
@MemberwiseInit(.public)
public struct WeaponMasteries: Equatable, Hashable, Sendable {
    /// Weapons whose mastery properties can be used, with a set for each choice that the player has, or empty for any
    /// weapon that the character has proficiency with.
    @Init(label: "_")
    public var weapons: [WeaponProficiencies] = []

    /// Number of kinds of weapon, from each level that changes it, or empty when ``weapons`` says.
    public var progression: [Int: Int] = [:]
}
