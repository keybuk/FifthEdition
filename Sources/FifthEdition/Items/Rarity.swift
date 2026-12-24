//
//  Rarity.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// How rare an item is.
///
/// Values are ordered from the most to the least common, with those that aren't a rarity last.
public enum Rarity: String, CaseIterable, Codable, Sendable {
    /// Mundane, and so without a rarity.
    case none

    /// Common magic, such as a potion of healing.
    case common

    /// Uncommon magic, such as a bag of holding.
    case uncommon

    /// Rare magic, such as a flame tongue.
    case rare

    /// Very rare magic, such as a carpet of flying.
    case veryRare = "very rare"

    /// Legendary magic, such as a holy avenger.
    case legendary

    /// An artifact, of which there is only one.
    case artifact

    /// Rarity that depends on the kind of the item.
    case varies

    /// Mundane, but of a rarity that isn't given.
    case unknown

    /// Magic, but of a rarity that isn't given.
    case unknownMagic = "unknown (magic)"
}

extension Rarity: Comparable {
    /// Compares by the order of the cases.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}

public extension Rarity {
    /// Whether the books print the rarity with the item.
    ///
    /// They leave it out of an item that has none, or that isn't known to have one.
    var isPrinted: Bool {
        switch self {
        case .none, .unknown, .unknownMagic: false
        case .common, .uncommon, .rare, .veryRare, .legendary, .artifact, .varies: true
        }
    }
}
