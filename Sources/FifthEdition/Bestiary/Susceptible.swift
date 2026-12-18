//
//  Susceptible.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/30/26.
//

import RawRepresentableOptions

/// Condition affecting a creature.
///
/// A condition is a temporary game state. The definition of a condition says how it affects its recipient.
@RawRepresentableOptions
public struct Condition: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Unable to see.
    public static var blinded: Self

    /// Under the sway of another creature.
    public static var charmed: Self

    /// Unable to hear.
    public static var deafened: Self

    /// Worn down, in cumulative levels.
    public static var exhaustion: Self

    /// Afraid of the source of its fear.
    public static var frightened: Self

    /// Held in place by another creature.
    public static var grappled: Self

    /// Unable to take actions or reactions.
    public static var incapacitated: Self

    /// Unable to be seen without magic or a special sense.
    public static var invisible: Self

    /// Unable to move or act.
    public static var paralyzed: Self

    /// Transformed into a solid, inanimate substance.
    public static var petrified: Self

    /// Weakened by poison.
    public static var poisoned: Self

    /// Lying on the ground.
    public static var prone: Self

    /// Bound and unable to move.
    public static var restrained: Self

    /// Dazed and unable to act.
    public static var stunned: Self

    /// Unaware of its surroundings and unable to act.
    public static var unconscious: Self

    /// Afflicted by a disease.
    public static var disease: Self
}

/// Immunity, resistance, or vulnerability to a condition or type of damage.
///
/// ``condition(_:)`` represents a creature's immunity to a condition, while ``damage(_:)`` represents a creature's
/// immunity, resistance, or vulnerability to a type of damage.
///
/// Recursively expanded sets of conditions or damage types, along with rules given as human-readable text, are given
/// in the associated values of ``susceptible(_:preNote:note:isConditional:)``.
///
/// The `isConditional` associated value when `true` specifies that the text is formatted as a sentence, when
/// omitted, it is formatted as a grouping, for example:
/// ```swift
/// Susceptible.susceptible([.damage(.fire), damage(.lightning)])
///     .formatted()
/// // "Fire, Lightning"
///
/// Susceptible.susceptible([.damage(.bludgeoning), damage(.piercing), damage(.slashing)],
///     .note: "from nonmagical weapons that aren't silvered", isConditional: true))
///     .formatted()
/// // "Bludgeoning, Piercing, and Slashing from nonmagical weapons that aren't silvered"
/// ```
///
/// Special rules are given as human-readable text in the associated value of ``special(_:)``.
///
/// The `preNote` and `note` associated values, and the text of ``special(_:)``, may contain inline markup, see
/// <doc:Markup>.
public enum Susceptible: Equatable, Hashable, Sendable {
    /// Immunity to a condition.
    case condition(Condition)

    /// Immunity, resistance, or vulnerability to a type of damage.
    case damage(Damage)

    /// Set of conditions or damage types sharing the same rules; `preNote` and `note` are human-readable text placed
    /// before and after the set, and `isConditional` is `true` when they are formatted together as a sentence.
    case susceptible(Set<Susceptible>, preNote: String? = nil, note: String? = nil, isConditional: Bool = false)

    /// Special rules, given as human-readable text.
    case special(String)
}

extension Susceptible: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.condition(lhsCondition), .condition(rhsCondition)):
            lhsCondition.rawValue < rhsCondition.rawValue
        case let (.damage(lhsDamage), .damage(rhsDamage)):
            lhsDamage.rawValue < rhsDamage.rawValue
        case let (.susceptible(lhsSusceptible, lhsPreNote, lhsNote, lhsIsConditional),
                  .susceptible(rhsSusceptible, rhsPreNote, rhsNote, rhsIsConditional)):
            if lhsSusceptible != rhsSusceptible {
                lhsSusceptible.sorted().lexicographicallyPrecedes(rhsSusceptible.sorted())
            } else if lhsPreNote != rhsPreNote {
                switch (lhsPreNote, rhsPreNote) {
                case let (lhsPreNote?, rhsPreNote?): lhsPreNote < rhsPreNote
                case (nil, _?): true
                default: false
                }
            } else if lhsNote != rhsNote {
                switch (lhsNote, rhsNote) {
                case let (lhsNote?, rhsNote?): lhsNote < rhsNote
                case (nil, _?): true
                default: false
                }
            } else {
                !lhsIsConditional && rhsIsConditional
            }
        case let (.special(lhsSpecial), .special(rhsSpecial)):
            lhsSpecial < rhsSpecial
        case (_, .special): true
        case (.special, _): false
        case (_, .susceptible): true
        case (.susceptible, _): false
        case (_, .condition): true
        case (.condition, _): false
        default: false
        }
    }
}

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
