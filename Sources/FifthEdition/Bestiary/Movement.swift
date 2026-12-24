//
//  Movement.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

/// Modes of movement.
///
/// On its turn, a creature can move a distance equal to its Speed or less. These different modes of movement can be
/// combined, or they can constitute its entire move.
public enum Movement: String, CaseIterable, Codable, CodingKeyRepresentable, Sendable {
    /// Moving across the ground.
    case walk

    /// Moving through sand, earth, mud, or ice.
    case burrow

    /// Moving on vertical surfaces.
    case climb

    /// Moving through the air.
    case fly

    /// Moving through water.
    case swim
}

extension Movement: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
