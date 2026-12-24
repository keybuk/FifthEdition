//
//  ItemProperty.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

/// Property of a weapon or other item.
///
/// A property is identified by the abbreviation that the data uses for it, and ``name`` is what the books call it.
@RawRepresentableOptions
public struct ItemProperty: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Shoots ammunition.
    @Option("A") public static var ammunition: Self

    /// Can spray an area.
    @Option("BF") public static var burstFire: Self

    /// Grows in power with the character that has it.
    @Option("Evo") public static var evolvingItem: Self

    /// Can be used with Dexterity.
    @Option("F") public static var finesse: Self

    /// Shoots the ammunition of firearms.
    @Option("AF") public static var firearmAmmunition: Self

    /// Too heavy for the small or weak.
    @Option("H") public static var heavy: Self

    /// Light enough to use one in each hand.
    @Option("L") public static var light: Self

    /// Takes time to load.
    @Option("LD") public static var loading: Self

    /// Hits things further away than usual.
    @Option("R") public static var reach: Self

    /// Needs reloading after a number of shots.
    @Option("RLD") public static var reload: Self

    /// Can be thrown.
    @Option("T") public static var thrown: Self

    /// Takes both hands to use.
    @Option("2H") public static var twoHanded: Self

    /// Can be used with one or two hands.
    @Option("V") public static var versatile: Self

    /// Is a vestige of divergence.
    @Option("Vst") public static var vestige: Self

    /// Has rules of its own, in the text of the item.
    @Option("S") public static var special: Self
}

extension ItemProperty: Comparable {
    /// Properties are ordered by name, as in the books' lists of them.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        (lhs.name, lhs.rawValue) < (rhs.name, rhs.rawValue)
    }
}

public extension ItemProperty {
    /// Name of the property, or its abbreviation when it isn't one of the options.
    var name: String {
        switch self {
        case .ammunition: "Ammunition"
        case .burstFire: "Burst Fire"
        case .evolvingItem: "Evolving Item"
        case .finesse: "Finesse"
        case .firearmAmmunition: "Ammunition"
        case .heavy: "Heavy"
        case .light: "Light"
        case .loading: "Loading"
        case .reach: "Reach"
        case .reload: "Reload"
        case .thrown: "Thrown"
        case .twoHanded: "Two-Handed"
        case .versatile: "Versatile"
        case .vestige: "Vestige"
        case .special: "Special"
        default: rawValue
        }
    }
}
