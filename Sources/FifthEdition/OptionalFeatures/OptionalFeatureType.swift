//
//  OptionalFeatureType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Type of optional feature.
///
/// A class or subclass gives a character features of a type, such as a warlock's Eldritch Invocations, for the player
/// to
/// choose from.
public enum OptionalFeatureType: String, CaseIterable, Codable, Sendable {
    /// Formula of an alchemist.
    case alchemicalFormula = "Alchemical Formula"

    /// Shot of an arcane archer.
    case arcaneShot = "Arcane Shot"

    /// Shot of an arcane archer, as first tested in Unearthed Arcana.
    case arcaneShotV1 = "Arcane Shot, V1 (UA)"

    /// Shot of an arcane archer, as tested again in Unearthed Arcana.
    case arcaneShotV2 = "Arcane Shot, V2 (UA)"

    /// Infusion of an artificer.
    case artificerInfusion = "Artificer Infusion"

    /// Fighting style of a bard.
    case bardFightingStyle = "Fighting Style; Bard"

    /// Maneuver of a battle master.
    case battleMasterManeuver = "Maneuver, Battle Master"

    /// Maneuver of a cavalier, as tested in Unearthed Arcana.
    case cavalierManeuver = "Maneuver, Cavalier V2 (UA)"

    /// Invocation of a warlock.
    case eldritchInvocation = "Eldritch Invocation"

    /// Discipline of a monk of the Four Elements.
    case elementalDiscipline = "Elemental Discipline"

    /// Fighting style of a fighter.
    case fighterFightingStyle = "Fighting Style; Fighter"

    /// Maneuver that belongs to no one subclass.
    case maneuver = "Maneuver"

    /// Metamagic of a sorcerer.
    case metamagic = "Metamagic"

    /// Resonant of a wizard who studies true names.
    case onomancyResonant = "Onomancy Resonant"

    /// Boon of a warlock's patron.
    case pactBoon = "Pact Boon"

    /// Fighting style of a paladin.
    case paladinFightingStyle = "Fighting Style; Paladin"

    /// Fighting style of a ranger.
    case rangerFightingStyle = "Fighting Style; Ranger"

    /// Perk of being renowned in a group.
    case renownPerk = "Renown Perk"

    /// Rune of a rune knight.
    case rune = "Rune Knight Rune"

    /// Trick of someone well traveled.
    case travelersTrick = "Traveler's Trick"

    /// Feature of no other type.
    case other = "Other"
}

extension OptionalFeatureType: Comparable {
    /// Types have no order of their own, so are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
