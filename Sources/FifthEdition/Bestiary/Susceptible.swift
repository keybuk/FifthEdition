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
    private enum Options: String {
        /// Unable to see.
        case blinded

        /// Under the sway of another creature.
        case charmed

        /// Unable to hear.
        case deafened

        /// Worn down, in cumulative levels.
        case exhaustion

        /// Afraid of the source of its fear.
        case frightened

        /// Held in place by another creature.
        case grappled

        /// Unable to take actions or reactions.
        case incapacitated

        /// Unable to be seen without magic or a special sense.
        case invisible

        /// Unable to move or act.
        case paralyzed

        /// Transformed into a solid, inanimate substance.
        case petrified

        /// Weakened by poison.
        case poisoned

        /// Lying on the ground.
        case prone

        /// Bound and unable to move.
        case restrained

        /// Dazed and unable to act.
        case stunned

        /// Unaware of its surroundings and unable to act.
        case unconscious

        /// Afflicted by a disease.
        case disease
    }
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
    case condition(Condition)
    case damage(Damage)
    case susceptible(Set<Susceptible>, preNote: String? = nil, note: String? = nil, isConditional: Bool = false)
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
    private enum Options: String {
        /// Damage from corrosive substances.
        case acid

        /// Damage from blunt force.
        case bludgeoning

        /// Damage from freezing cold.
        case cold

        /// Damage from flames and heat.
        case fire

        /// Damage from pure magical energy.
        case force

        /// Damage from electricity.
        case lightning

        /// Damage from life-draining energy.
        case necrotic

        /// Damage from puncturing and impaling.
        case piercing

        /// Damage from venom and toxins.
        case poison

        /// Damage to the mind.
        case psychic

        /// Damage from searing light.
        case radiant

        /// Damage from cuts.
        case slashing

        /// Damage from concussive sound.
        case thunder
    }
}
