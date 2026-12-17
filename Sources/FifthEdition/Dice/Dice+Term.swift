//
//  Dice+Term.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

extension Dice {
    /// A notation added to, or subtracted from, the result of a larger notation.
    ///
    /// The add and subtract operations at the root of a notation split it into terms, and a notation without
    /// them is a single term. For example `2d6 + 1d8 - 3` has the terms `2d6`, `1d8` and a subtracted `3`, while
    /// `2d6` has only itself. Terms are compared in turn to order notations, and averaged apart so that dice are
    /// rounded before modifiers are added.
    struct Term {
        /// Notation added or subtracted.
        var notation: Dice

        /// Whether the notation is subtracted from the result, rather than added to it.
        var isSubtracted: Bool
    }

    /// Terms of the notation, split at the add and subtract operations at its root.
    var terms: [Term] {
        terms(isSubtracted: false)
    }

    /// Returns the terms of the notation, split at the add and subtract operations at its root.
    /// - Parameter isSubtracted: Whether the notation is itself subtracted, which reverses the sign of its terms.
    /// - Returns: Terms of the notation, in the order written.
    private func terms(isSubtracted: Bool) -> [Term] {
        switch self {
        case let .operation(.add, lhs, rhs):
            lhs.terms(isSubtracted: isSubtracted) + rhs.terms(isSubtracted: isSubtracted)
        case let .operation(.subtract, lhs, rhs):
            lhs.terms(isSubtracted: isSubtracted) + rhs.terms(isSubtracted: !isSubtracted)
        default:
            [Term(notation: self, isSubtracted: isSubtracted)]
        }
    }
}
