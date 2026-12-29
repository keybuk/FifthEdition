//
//  OptionalFeatureType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

/// Type of optional feature.
///
/// A class or subclass gives a character features of a type, such as a warlock's Eldritch Invocations, for the player
/// to choose from.
@RawRepresentableOptions
public struct OptionalFeatureType: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Formula of an alchemist.
    @Option("Alchemical Formula") public static var alchemicalFormula: Self

    /// Shot of an arcane archer.
    @Option("Arcane Shot") public static var arcaneShot: Self

    /// Shot of an arcane archer, as first tested in Unearthed Arcana.
    @Option("Arcane Shot, V1 (UA)") public static var arcaneShotV1: Self

    /// Shot of an arcane archer, as tested again in Unearthed Arcana.
    @Option("Arcane Shot, V2 (UA)") public static var arcaneShotV2: Self

    /// Infusion of an artificer.
    @Option("Artificer Infusion") public static var artificerInfusion: Self

    /// Fighting style of a bard.
    @Option("Fighting Style; Bard") public static var bardFightingStyle: Self

    /// Maneuver of a battle master.
    @Option("Maneuver, Battle Master") public static var battleMasterManeuver: Self

    /// Maneuver of a cavalier, as tested in Unearthed Arcana.
    @Option("Maneuver, Cavalier V2 (UA)") public static var cavalierManeuver: Self

    /// Invocation of a warlock.
    @Option("Eldritch Invocation") public static var eldritchInvocation: Self

    /// Discipline of a monk of the Four Elements.
    @Option("Elemental Discipline") public static var elementalDiscipline: Self

    /// Fighting style of a fighter.
    @Option("Fighting Style; Fighter") public static var fighterFightingStyle: Self

    /// Maneuver that belongs to no one subclass.
    @Option("Maneuver") public static var maneuver: Self

    /// Metamagic of a sorcerer.
    @Option("Metamagic") public static var metamagic: Self

    /// Resonant of a wizard who studies true names.
    @Option("Onomancy Resonant") public static var onomancyResonant: Self

    /// Boon of a warlock's patron.
    @Option("Pact Boon") public static var pactBoon: Self

    /// Fighting style of a paladin.
    @Option("Fighting Style; Paladin") public static var paladinFightingStyle: Self

    /// Fighting style of a ranger.
    @Option("Fighting Style; Ranger") public static var rangerFightingStyle: Self

    /// Perk of being renowned in a group.
    @Option("Renown Perk") public static var renownPerk: Self

    /// Rune of a rune knight.
    @Option("Rune Knight Rune") public static var rune: Self

    /// Trick of someone well traveled.
    @Option("Traveler's Trick") public static var travelersTrick: Self

    /// Feature of no other type.
    @Option("Other") public static var other: Self
}

extension OptionalFeatureType: Comparable {
    /// Types have no order of their own, so are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
