//
//  Action.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/23/26.
//

import RawRepresentableOptions

/// Action that a creature can take.
///
/// These are the actions that the Player's Handbook gives to every creature, on its turn or in reaction to something.
/// Other books add more, which have no option of their own. The actions in the stat block of a creature are each a
/// ``Creature/Action``.
@RawRepresentableOptions
public struct Action: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Make a melee or ranged attack.
    @Option("Attack") public static var attack: Self

    /// Cast a spell, in the time that it takes.
    @Option("Cast a Spell") public static var castASpell: Self

    /// Move further than usual.
    @Option("Dash") public static var dash: Self

    /// Move without provoking opportunity attacks.
    @Option("Disengage") public static var disengage: Self

    /// Focus on avoiding attacks.
    @Option("Dodge") public static var dodge: Self

    /// Put on a shield, or take it off.
    @Option("Don or Doff a Shield") public static var donOrDoffAShield: Self

    /// Stop concentrating on a spell or other effect.
    @Option("End Concentration") public static var endConcentration: Self

    /// Break free from another creature's grasp.
    @Option("Escape a Grapple") public static var escapeAGrapple: Self

    /// Grab hold of another creature.
    @Option("Grapple") public static var grapple: Self

    /// Lend aid to another creature.
    @Option("Help") public static var help: Self

    /// Try not to be seen.
    @Option("Hide") public static var hide: Self

    /// Do something that no other action covers.
    @Option("Improvising an Action") public static var improvisingAnAction: Self

    /// Urge a monster to do something.
    @Option("Influence") public static var influence: Self

    /// Cast a spell, or use a magical feature or item.
    @Option("Magic") public static var magic: Self

    /// Strike at a creature as it leaves reach.
    @Option("Opportunity Attack") public static var opportunityAttack: Self

    /// Speak, gesture, or do something else that takes no real time.
    @Option("Other Activity") public static var otherActivity: Self

    /// Wait for something to happen before acting.
    @Option("Ready") public static var ready: Self

    /// Look for something that isn't obvious.
    @Option("Search") public static var search: Self

    /// Push another creature away, or to the ground.
    @Option("Shove") public static var shove: Self

    /// Give first aid to a creature that is dying.
    @Option("Stabilize a Creature") public static var stabilizeACreature: Self

    /// Recall or work out a piece of information.
    @Option("Study") public static var study: Self

    /// Attack with a light weapon in the other hand.
    @Option("Two-Weapon Fighting") public static var twoWeaponFighting: Self

    /// Use an object that needs an action of its own.
    @Option("Use an Object") public static var useAnObject: Self

    /// Use an object that isn't magical.
    @Option("Utilize") public static var utilize: Self
}
