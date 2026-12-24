//
//  ObjectType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Kind of an object.
public enum ObjectType: String, CaseIterable, Sendable {
    /// Object of any size and material, for which the rules give a range of values.
    case generic

    /// Weapon that takes a crew to fire, for use against fortifications.
    case siegeWeapon

    /// Object of no particular kind.
    case unknown
}
