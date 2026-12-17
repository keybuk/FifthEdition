//
//  Dice+Comparable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

extension Dice: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let (lhsTerms, rhsTerms) = (lhs.terms, rhs.terms)
        return if lhsTerms.lexicographicallyPrecedes(rhsTerms, by: { $0.precedes($1) }) {
            true
        } else if rhsTerms.lexicographicallyPrecedes(lhsTerms, by: { $0.precedes($1) }) {
            false
        } else {
            lhs.precedesByStructure(rhs)
        }
    }

    /// Returns whether this notation is ordered before another whose terms compare as equal.
    ///
    /// Dice are ordered by die, then count, then selection, and before numbers; variables and functions follow,
    /// and operations come last, in order of precedence.
    ///
    /// - Parameter other: Notation to compare with.
    /// - Returns: `true` if this notation is ordered before `other`.
    fileprivate func precedesByStructure(_ other: Self) -> Bool {
        switch (self, other) {
        case let (.dice(lhsDie, lhsCount, lhsSelection), .dice(rhsDie, rhsCount, rhsSelection)):
            if lhsDie != rhsDie {
                lhsDie < rhsDie
            } else if lhsCount != rhsCount {
                lhsCount < rhsCount
            } else if let lhsSelection, let rhsSelection {
                lhsSelection.precedes(rhsSelection)
            } else {
                lhsSelection == nil && rhsSelection != nil
            }
        case let (.function(lhsFunction, lhsValue), .function(rhsFunction, rhsValue)):
            if lhsFunction != rhsFunction { lhsFunction.rawValue < rhsFunction.rawValue } else { lhsValue < rhsValue }
        case let (.fixed(lhsValue), .fixed(rhsValue)):
            lhsValue < rhsValue
        case let (.operation(lhsOperation, lhsLhs, lhsRhs), .operation(rhsOperation, rhsLhs, rhsRhs)):
            if lhsOperation != rhsOperation {
                lhsOperation < rhsOperation
            } else if lhsLhs != rhsLhs {
                lhsLhs < rhsLhs
            } else {
                lhsRhs < rhsRhs
            }
        case let (.variable(lhsVariable), .variable(rhsVariable)):
            lhsVariable.string < rhsVariable.string
        case (.dice, _),
             (.fixed, .variable), (.fixed, .function), (.fixed, .operation),
             (.variable, .function), (.variable, .operation),
             (.function, .operation):
            true
        default: false
        }
    }
}

private extension Dice.Term {
    /// Largest value the term can contribute to the result.
    var largestValue: Double {
        if isSubtracted { -notation.bounds.lowerBound } else { notation.bounds.upperBound }
    }

    /// Returns whether this term is ordered before another.
    ///
    /// Terms are ordered by the largest value they can contribute, then by the structure of their notation,
    /// with a subtracted term before the same term added.
    ///
    /// - Parameter other: Term to compare with.
    /// - Returns: `true` if this term is ordered before `other`.
    func precedes(_ other: Self) -> Bool {
        if largestValue != other.largestValue {
            largestValue < other.largestValue
        } else if notation != other.notation {
            notation.precedesByStructure(other.notation)
        } else {
            isSubtracted && !other.isSubtracted
        }
    }
}
