//
//  ActionTag.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

/// Tag for a notable action of a creature, used for filtering.
public enum ActionTag: String, CaseIterable, Codable, Sendable {
    /// Creature has a breath weapon.
    case breathWeapon = "Breath Weapon"

    /// Creature has the Frightful Presence action.
    case frightfulPresence = "Frightful Presence"

    /// Creature has the Multiattack action.
    case multiattack = "Multiattack"

    /// Creature has the Parry reaction.
    case parry = "Parry"

    /// Creature can change its shape.
    case shapechanger = "Shapechanger"

    /// Creature can swallow its targets.
    case swallow = "Swallow"

    /// Creature can teleport.
    case teleport = "Teleport"

    /// Creature attacks with tentacles.
    case tentacles = "Tentacles"
}
