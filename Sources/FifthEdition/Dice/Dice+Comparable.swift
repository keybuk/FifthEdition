//
//  Dice+Comparable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

extension Dice: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let (lhsAverage, rhsAverage) = (lhs.comparableAverage, rhs.comparableAverage)
        return if lhsAverage != rhsAverage { lhsAverage < rhsAverage } else { lhs.precedesByStructure(rhs) }
    }

    /// Average roll, without the error of floating-point arithmetic that would order equal averages at random.
    private var comparableAverage: Double {
        (mean * 1e9).rounded() / 1e9
    }

    /// Returns whether this notation is ordered before another with the same average.
    ///
    /// Dice are ordered by die, then count, then selection, and before numbers; variables and functions follow,
    /// and operations come last, in order of precedence.
    ///
    /// - Parameter other: Notation to compare with.
    /// - Returns: `true` if this notation is ordered before `other`.
    private func precedesByStructure(_ other: Self) -> Bool {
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
