//
//  ArmorClass.swift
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
