//
//  Damage.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/30/26.
//

import RawRepresentableOptions

/// Type of damage.
///
/// Each instance of damage has a type, like ``fire`` or ``slashing``. Damage types have no rules of their own, but
/// other rules, such as Resistance, rely on damage types.
@RawRepresentableOptions
public struct Damage: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Damage from corrosive substances.
    public static var acid: Self

    /// Damage from blunt force.
    public static var bludgeoning: Self

    /// Damage from freezing cold.
    public static var cold: Self

    /// Damage from flames and heat.
    public static var fire: Self

    /// Damage from pure magical energy.
    public static var force: Self

    /// Damage from electricity.
    public static var lightning: Self

    /// Damage from life-draining energy.
    public static var necrotic: Self

    /// Damage from puncturing and impaling.
    public static var piercing: Self

    /// Damage from venom and toxins.
    public static var poison: Self

    /// Damage to the mind.
    public static var psychic: Self

    /// Damage from searing light.
    public static var radiant: Self

    /// Damage from cuts.
    public static var slashing: Self

    /// Damage from concussive sound.
    public static var thunder: Self
}
