//
//  Susceptible.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/30/26.
//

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
/// The susceptibilities that a player chooses from, as some species and feats give them, are in the associated values
/// of
/// ``choice(_:count:)``.
///
/// Special rules are given as human-readable text in the associated value of ``special(_:)``.
///
/// The `preNote` and `note` associated values, and the text of ``special(_:)``, may contain inline markup, see
/// <doc:Markup>.
public enum Susceptible: Equatable, Hashable, Sendable {
    /// Number of susceptibilities of the player's choice from a set.
    case choice(Set<Susceptible>, count: Int = 1)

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
        case let (.choice(lhsChoices, lhsCount), .choice(rhsChoices, rhsCount)):
            if lhsChoices != rhsChoices {
                lhsChoices.sorted().lexicographicallyPrecedes(rhsChoices.sorted())
            } else {
                lhsCount < rhsCount
            }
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
        case (_, .choice): true
        case (.choice, _): false
        case (_, .susceptible): true
        case (.susceptible, _): false
        case (_, .condition): true
        case (.condition, _): false
        default: false
        }
    }
}
