//
//  SpellSchool.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

/// School of magic.
public enum SpellSchool: String, CaseIterable, Codable, Sendable {
    /// Prevents or reverses harmful effects.
    case abjuration

    /// Transports creatures or objects.
    case conjuration

    /// Reveals information.
    case divination

    /// Influences minds.
    case enchantment

    /// Channels energy to create effects that are often destructive.
    case evocation

    /// Deceives the mind or senses.
    case illusion

    /// Manipulates life and death.
    case necromancy

    /// Transforms creatures or objects.
    case transmutation

    /// Psionic powers, which belong to no school of magic.
    case psionic
}
