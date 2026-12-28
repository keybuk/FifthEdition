//
//  HoardValuables.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

/// Gemstones or art objects that are found in a hoard.
///
/// Each has the value of a ``ValuablesTable``, which says what it is.
@MemberwiseInit(.public)
public struct HoardValuables: Equatable, Hashable, Sendable {
    /// Dice to roll for the number of them.
    public var amount: Dice

    /// Value of each one.
    public var value: Value
}

public extension HoardValuables {
    /// Value of each gemstone or art object.
    enum Value: Equatable, Hashable, Sendable {
        /// Value in gold pieces.
        case fixed(Int)

        /// Value that is found by rolling a d100, and comparing it with the rows.
        case rolled([Row])
    }
}

public extension HoardValuables {
    /// Row of a table of values.
    @MemberwiseInit(.public)
    struct Row: Equatable, Hashable, Sendable {
        /// Rolls of a d100 that match the row.
        public var rolls: ClosedRange<Int>

        /// Value in gold pieces.
        public var value: Int
    }
}
