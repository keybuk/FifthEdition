//
//  HitPoints.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

/// Hit points.
///
/// Hit Points represent durability and the will to live, usually provided as a ``Dice`` formula given in
/// the associated value of ``hp(_:given:isTemporary:)``. The `given` associated value is `nil` if the creature's hit
/// points matches the ``Dice/average``, otherwise provides the actual hit points value.
///
/// In the event the formula is not parseable, the average and formula are given in the associated values of
/// ``other(_:formula:isTemporary:)``.
///
/// Objects have a fixed number of hit points and no formula, given in the associated value of ``fixed(_:)``.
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

    /// Hit Points given as a fixed number with no formula, such as those of an object.
    case fixed(Int)

    /// Special rules, given as human-readable text.
    case special(String, isTemporary: Bool = false)
}

extension HitPoints: ExpressibleByStringLiteral {
    /// Initialize from a string literal.
    ///
    /// Sets ``hp(_:given:isTemporary:)`` when `value` is parseable as a ``Dice`` formula, otherwise sets
    /// ``special(_:isTemporary:)``.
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
        case let (.fixed(lhsHp), .fixed(rhsHp)):
            lhsHp < rhsHp
        case let (.hp(lhsHp, lhsGiven, _), .fixed(rhsHp)):
            (lhsGiven ?? lhsHp.average) <= rhsHp
        case let (.fixed(lhsHp), .hp(rhsHp, rhsGiven, _)):
            lhsHp < (rhsGiven ?? rhsHp.average)
        case let (.other(lhsHp, _, _), .fixed(rhsHp)):
            lhsHp <= rhsHp
        case let (.fixed(lhsHp), .other(rhsHp, _, _)):
            lhsHp < rhsHp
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

extension HitPoints {
    /// Creates hit points from their average and the text of their formula.
    ///
    /// Sets ``hp(_:given:isTemporary:)`` when `formula` is parseable as a ``Dice`` formula, otherwise sets
    /// ``other(_:formula:isTemporary:)``.
    ///
    /// - Parameters:
    ///   - average: Hit Points value.
    ///   - formula: Text of the formula.
    ///   - isTemporary: Whether the creature gains these as Temporary Hit Points.
    init(average: Int, formula: String, isTemporary: Bool) {
        if let notation = Dice(string: formula) {
            self = .hp(notation, given: average != notation.average ? average : nil, isTemporary: isTemporary)
        } else {
            self = .other(average, formula: formula, isTemporary: isTemporary)
        }
    }
}

public extension HitPoints {
    /// Whether the creature gains these as Temporary Hit Points.
    var isTemporary: Bool {
        switch self {
        case let .hp(_, _, isTemporary), let .other(_, _, isTemporary), let .special(_, isTemporary): isTemporary
        case .fixed: false
        }
    }
}
