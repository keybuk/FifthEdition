//
//  WeaponCategory.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Category of weapons.
public enum WeaponCategory: String, CaseIterable, Codable, Sendable {
    /// Weapons that most people can use.
    case simple

    /// Weapons that take training to use well.
    case martial
}

extension WeaponCategory: Comparable {
    /// Simple weapons are ordered before martial weapons, as in the books' tables of weapons.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
