//
//  SenseRange.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

/// Sense with its range.
///
/// Some creatures and objects have special senses that help them perceive things in certain situations. A ``Sense`` is
/// the sense itself, given here in the associated values of ``sense(_:range:note:)``, where `range` provides the range
/// of the sense in feet and `note` provides additional optional human-readable text.
///
/// Special rules are given as human-readable text in the associated value of ``special(_:)``.
///
/// The `note` associated value, and the text of ``special(_:)``, may contain inline markup, see <doc:Markup>.
public enum SenseRange: Equatable, Hashable, Sendable {
    /// Sense with a range in feet; `note` is additional human-readable text.
    case sense(Sense, range: Int, note: String? = nil)

    /// Special rules, given as human-readable text.
    case special(String)
}

extension SenseRange: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.sense(lhsSense, lhsRange, lhsNote), .sense(rhsSense, rhsRange, rhsNote)):
            if lhsSense != rhsSense {
                lhsSense.rawValue < rhsSense.rawValue
            } else if lhsRange != rhsRange {
                lhsRange < rhsRange
            } else {
                switch (lhsNote, rhsNote) {
                case let (lhsNote?, rhsNote?): lhsNote < rhsNote
                case (nil, _?): true
                default: false
                }
            }
        case let (.special(lhsSpecial), .special(rhsSpecial)):
            lhsSpecial < rhsSpecial
        case (_, .special): true
        default: false
        }
    }
}
