//
//  SpellSchool.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import RawRepresentableOptions

/// School of magic.
@RawRepresentableOptions
public struct SpellSchool: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Prevents or reverses harmful effects.
    public static var abjuration: Self

    /// Transports creatures or objects.
    public static var conjuration: Self

    /// Reveals information.
    public static var divination: Self

    /// Influences minds.
    public static var enchantment: Self

    /// Channels energy to create effects that are often destructive.
    public static var evocation: Self

    /// Deceives the mind or senses.
    public static var illusion: Self

    /// Manipulates life and death.
    public static var necromancy: Self

    /// Transforms creatures or objects.
    public static var transmutation: Self

    /// Psionic powers, which belong to no school of magic.
    public static var psionic: Self
}
