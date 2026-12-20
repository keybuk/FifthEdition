//
//  Telepathy.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/20/26.
//

/// Telepathic range.
///
/// Telepathy is a magical ability that allows a creature to communicate mentally with another creature within a
/// specified range given in the associated value of ``telepathy(range:note:)``. Additional human-readable text may be
/// provided in `note`.
///
/// Special rules are given as human-readable text in the associated value of ``special(_:)``.
///
/// For convenience, ``init(integerLiteral:)`` and ``init(stringLiteral:)`` permit ``Telepathy`` values to be
/// specified as integer and string literals.
///
/// The `note` associated value, and the text of ``special(_:)``, may contain inline markup, see <doc:Markup>.
public enum Telepathy: Equatable, Hashable, Sendable {
    /// Telepathy with a range in feet; `note` is additional human-readable text.
    case telepathy(range: Int, note: String? = nil)

    /// Special rules, given as human-readable text.
    case special(String)
}

extension Telepathy: ExpressibleByIntegerLiteral, ExpressibleByStringLiteral {
    /// Initialize ``telepathy(range:note:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .telepathy(range: value)
    }

    /// Initialize ``special(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .special(value)
    }
}
