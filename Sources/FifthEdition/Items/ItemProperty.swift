//
//  ItemProperty.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

/// Property of a weapon or other item.
@RawRepresentableOptions
public struct ItemProperty: CaseIterable, Equatable, Hashable, Sendable {
    /// Shoots ammunition.
    @Option("Ammunition") public static var ammunition: Self

    /// Can spray an area.
    @Option("Burst Fire") public static var burstFire: Self

    /// Grows in power with the character that has it.
    @Option("Evolving Item") public static var evolvingItem: Self

    /// Can be used with Dexterity.
    @Option("Finesse") public static var finesse: Self

    /// Shoots the ammunition of firearms.
    @Option("Firearm Ammunition") public static var firearmAmmunition: Self

    /// Too heavy for the small or weak.
    @Option("Heavy") public static var heavy: Self

    /// Light enough to use one in each hand.
    @Option("Light") public static var light: Self

    /// Takes time to load.
    @Option("Loading") public static var loading: Self

    /// Hits things further away than usual.
    @Option("Reach") public static var reach: Self

    /// Needs reloading after a number of shots.
    @Option("Reload") public static var reload: Self

    /// Can be thrown.
    @Option("Thrown") public static var thrown: Self

    /// Takes both hands to use.
    @Option("Two-Handed") public static var twoHanded: Self

    /// Can be used with one or two hands.
    @Option("Versatile") public static var versatile: Self

    /// Is a vestige of divergence.
    @Option("Vestige") public static var vestige: Self

    /// Has rules of its own, in the text of the item.
    @Option("Special") public static var special: Self
}

extension ItemProperty: Comparable {
    /// Properties are ordered by name, as in the books' lists of them.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
