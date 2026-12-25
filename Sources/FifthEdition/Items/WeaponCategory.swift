//
//  WeaponCategory.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

/// Category of weapons.
///
/// Homebrew may have categories of its own. The options are in the order of the books' tables of weapons.
@RawRepresentableOptions
public struct WeaponCategory: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Weapons that most people can use.
    public static var simple: Self

    /// Weapons that take training to use well.
    public static var martial: Self
}

extension WeaponCategory: Comparable {
    /// Simple weapons are ordered before martial weapons, as in the books' tables of weapons, and those before
    /// categories from homebrew, which are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let end = allCases.count
        return (allCases.firstIndex(of: lhs) ?? end, lhs.rawValue) < (allCases.firstIndex(of: rhs) ?? end, rhs.rawValue)
    }
}
