//
//  BastionFacility+HirelingCount.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

public extension BastionFacility {
    /// How many hirelings work in a facility.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct HirelingCount: Equatable, Hashable, Sendable {
        /// Number of hirelings.
        @Init(label: "_")
        public var number: Number

        /// Size of the facility that has this number of hirelings, or `nil` if every size does.
        public var space: Space?
    }
}

extension BastionFacility.HirelingCount: Comparable {
    /// Counts are ordered by the size of the facility, with those for every size first, and then by number.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs.space, rhs.space) {
        case let (lhs?, rhs?) where lhs != rhs: lhs < rhs
        case (nil, _?): true
        case (_?, nil): false
        default: lhs.number < rhs.number
        }
    }
}

public extension BastionFacility.HirelingCount {
    /// Number of hirelings.
    enum Number: Equatable, Hashable, Sendable {
        /// At least this many, where the description of the facility says how it gets more.
        case atLeast(Int)

        /// Exactly this many.
        case exact(Int)

        /// Any number in a range.
        case range(ClosedRange<Int>)
    }
}

extension BastionFacility.HirelingCount.Number: Comparable {
    /// Numbers are ordered by the fewest hirelings, and then by the most.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.sortKey < rhs.sortKey
    }
}

private extension BastionFacility.HirelingCount.Number {
    /// Fewest and most hirelings, and a tie-breaker for a range that holds only one number.
    var sortKey: (Int, Int, Int) {
        switch self {
        case let .atLeast(number): (number, .max, 2)
        case let .exact(number): (number, number, 0)
        case let .range(range): (range.lowerBound, range.upperBound, 1)
        }
    }
}
