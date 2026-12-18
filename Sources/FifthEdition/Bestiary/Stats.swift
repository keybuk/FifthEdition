//
//  Stats.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

/// Armor class.
///
/// A creature’s Armor Class represents how well the creature avoids being wounded in combat, typically in the range
/// `10...25` given in the associated value of ``ac(_:from:condition:inParens:)``. Human-readable text detailing the
/// source of the armor and any conditions for the choice are given in the `from` and `condition` associated values.
///
/// The `inParens` associated value specifies that the formatting is parenthesized and merged with any previously
/// parenthesized part, for example:
/// ```swift
/// [.ac(14, condition: "in bear form")].formatted()
/// // "14 in bear form"
///
/// [.ac(14, condition: "in bear form", inParens: true)].formatted()
/// // "(14 in bear form)"
///
/// [.ac(12, from: "natural armor"),
///  .ac(14, condition: "in bear form")].formatted()
/// // "12 (natural armor), 14 in bear form"
///
/// [.ac(12, from: "natural armor"),
///  .ac(14, condition: "in bear form", inParens: true)].formatted()
/// // "12 (natural armor; 14 in bear form)"
/// ```
///
/// Special rules are given as human-readable text in the associated value of ``special(_:)``.
///
/// For convenience, ``init(integerLiteral:)`` and ``init(stringLiteral:)`` permit ``ArmorClass`` values to be
/// specified as integer and string literals.
///
/// The `from` and `condition` associated values may contain inline markup, see <doc:Markup>.
public enum ArmorClass: Equatable, Hashable, Sendable {
    /// Armor Class; `from` lists the sources of the armor, `condition` is the circumstance in which it applies, and
    /// `inParens` is `true` when it is formatted within parentheses.
    case ac(Int, from: [String]? = nil, condition: String? = nil, inParens: Bool = false)

    /// Special rules, given as human-readable text.
    case special(String)
}

extension ArmorClass: ExpressibleByIntegerLiteral, ExpressibleByStringLiteral {
    /// Initialize ``ac(_:from:condition:inParens:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .ac(value)
    }

    /// Initialize ``special(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .special(value)
    }
}

extension ArmorClass: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.ac(lhsAc, lhsFrom, lhsCondition, lhsInParens), .ac(rhsAc, rhsFrom, rhsCondition, rhsInParens)):
            if lhsAc != rhsAc {
                lhsAc < rhsAc
            } else if lhsFrom != rhsFrom {
                switch (lhsFrom, rhsFrom) {
                case let (lhsFrom?, rhsFrom?): lhsFrom.lexicographicallyPrecedes(rhsFrom)
                case (nil, _?): true
                default: false
                }
            } else if lhsCondition != rhsCondition {
                switch (lhsCondition, rhsCondition) {
                case let (lhsCondition?, rhsCondition?): lhsCondition < rhsCondition
                case (nil, _?): true
                default: false
                }
            } else {
                !lhsInParens && rhsInParens
            }
        case let (.special(lhsSpecial), .special(rhsSpecial)):
            lhsSpecial < rhsSpecial
        case (_, .special): true
        default: false
        }
    }
}

/// Hit points.
///
/// Hit Points represent durability and the will to live, usually provided as a ``Dice`` formula given in
/// the associated value of ``hp(_:given:isTemporary:)``. The `given` associated value is `nil` if the creature's hit
/// points matches the ``Dice/average``, otherwise provides the actual hit points value.
///
/// In the event the formula is not parseable, the average and formula are given in the associated values of
/// ``other(_:formula:isTemporary:)``.
///
/// Special rules are given as human-readable text in the associated value of ``special(_:isTemporary:)``.
///
/// The `isTemporary` associated value is `true` when the creature gains these as Temporary Hit Points.
///
/// For convenience, ``init(stringLiteral:)``  permits ``HitPoints`` values to be specified as string literals.
///
/// The text of ``special(_:isTemporary:)`` may contain inline markup, see <doc:Markup>.
public enum HitPoints: Equatable, Hashable, Sendable {
    /// Hit Points given as a dice formula; `given` is the Hit Points value when it differs from the average of the
    /// formula.
    case hp(Dice, given: Int? = nil, isTemporary: Bool = false)

    /// Hit Points given as a fixed value, with the text of a formula that could not be parsed.
    case other(Int, formula: String, isTemporary: Bool = false)

    /// Special rules, given as human-readable text.
    case special(String, isTemporary: Bool = false)
}

extension HitPoints: ExpressibleByStringLiteral {
    /// Initialize from a string literal.
    ///
    /// Sets ``hp(_:given:)`` when `value` is parseable as a ``Dice`` formula, otherwise sets ``special(_:)``.
    public init(stringLiteral value: String) {
        if let dice = Dice(string: value) {
            self = .hp(dice)
        } else {
            self = .special(value)
        }
    }
}

extension HitPoints: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.hp(lhsHp, lhsGiven, lhsIsTemporary), .hp(rhsHp, rhsGiven, rhsIsTemporary)):
            if (lhsGiven ?? lhsHp.average) != (rhsGiven ?? rhsHp.average) {
                (lhsGiven ?? lhsHp.average) < (rhsGiven ?? rhsHp.average)
            } else if lhsHp != rhsHp {
                lhsHp < rhsHp
            } else if lhsGiven != rhsGiven {
                lhsGiven == nil
            } else {
                !lhsIsTemporary && rhsIsTemporary
            }
        case let (.other(lhsHp, lhsFormula, lhsIsTemporary), .other(rhsHp, rhsFormula, rhsIsTemporary)):
            if lhsHp != rhsHp {
                lhsHp < rhsHp
            } else if lhsFormula != rhsFormula {
                lhsFormula < rhsFormula
            } else {
                !lhsIsTemporary && rhsIsTemporary
            }
        case let (.hp(lhsHp, lhsGiven, _), .other(rhsHp, _, _)):
            if (lhsGiven ?? lhsHp.average) != rhsHp {
                (lhsGiven ?? lhsHp.average) < rhsHp
            } else {
                true
            }
        case let (.other(lhsHp, _, _), .hp(rhsHp, rhsGiven, _)):
            lhsHp < (rhsGiven ?? rhsHp.average)
        case let (.special(lhsSpecial, lhsIsTemporary), .special(rhsSpecial, rhsIsTemporary)):
            if lhsSpecial != rhsSpecial {
                lhsSpecial < rhsSpecial
            } else {
                !lhsIsTemporary && rhsIsTemporary
            }
        case (_, .special): true
        default: false
        }
    }
}

public extension HitPoints {
    /// Whether the creature gains these as Temporary Hit Points.
    var isTemporary: Bool {
        switch self {
        case let .hp(_, _, isTemporary), let .other(_, _, isTemporary), let .special(_, isTemporary): isTemporary
        }
    }
}

/// Modes of movement.
///
/// On its turn, a creature can move a distance equal to its Speed or less. These different modes of movement can be
/// combined, or they can constitute its entire move.
public enum Movement: String, CaseIterable, Codable, CodingKeyRepresentable, Sendable {
    /// Moving across the ground.
    case walk

    /// Moving through sand, earth, mud, or ice.
    case burrow

    /// Moving on vertical surfaces.
    case climb

    /// Moving through the air.
    case fly

    /// Moving through water.
    case swim
}

extension Movement: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}

/// Speed.
///
/// On its turn, a creature can move a distance equal to or less than its Speed, given in the associated value of
/// ``speed(_:condition:)``. Human-readable text detailing any conditions for the speed is given in the `condition`
/// associated value.
///
/// For convenience, ``init(integerLiteral:)`` permits ``Speed`` values to be specified as integer literals.
///
/// The `condition` associated value may contain inline markup, see <doc:Markup>.
public enum Speed: Equatable, Hashable, Sendable {
    /// Speed in feet; `condition` is the circumstance in which it applies.
    case speed(Int, condition: String? = nil)

    /// Speed is equal to the creature's walking speed.
    case walkingSpeed
}

extension Speed: ExpressibleByIntegerLiteral {
    /// Initialize ``speed(_:condition:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .speed(value)
    }
}

extension Speed: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.speed(lhsSpeed, lhsCondition), .speed(rhsSpeed, rhsCondition)):
            if lhsSpeed != rhsSpeed {
                lhsSpeed < rhsSpeed
            } else {
                switch (lhsCondition, rhsCondition) {
                case let (lhsCondition?, rhsCondition?): lhsCondition < rhsCondition
                case (nil, _?): true
                default: false
                }
            }
        case (.walkingSpeed, .walkingSpeed): false
        case (_, .walkingSpeed): true
        default: false
        }
    }
}
