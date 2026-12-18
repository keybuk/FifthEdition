//
//  SpellAttack.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

/// Type of attack made by a spell.
public enum SpellAttack: String, CaseIterable, Codable, Sendable {
    /// Melee spell attack.
    case melee

    /// Ranged spell attack.
    case ranged

    /// Attack that is neither melee nor ranged.
    case other
}
