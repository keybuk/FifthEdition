//
//  BastionFacility+Space.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import RawRepresentableOptions

public extension BastionFacility {
    /// Space that a facility takes up.
    @RawRepresentableOptions
    struct Space: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Up to 4 squares.
        public static var cramped: Self

        /// Up to 16 squares.
        public static var roomy: Self

        /// Up to 36 squares.
        public static var vast: Self
    }
}

extension BastionFacility.Space: Comparable {
    /// Spaces are ordered by size, with those from homebrew after the others, by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let end = allCases.count
        return (allCases.firstIndex(of: lhs) ?? end, lhs.rawValue) < (allCases.firstIndex(of: rhs) ?? end, rhs.rawValue)
    }
}

public extension BastionFacility.Space {
    /// Cost of adding a basic facility of this size to a bastion, or `nil` if the size is not known.
    var basicCost: Cost? {
        switch self {
        case .cramped: .copper(50000)
        case .roomy: .copper(100_000)
        case .vast: .copper(300_000)
        default: nil
        }
    }

    /// Number of days that it takes to add a basic facility of this size to a bastion, or `nil` if the size is not
    /// known.
    var basicDays: Int? {
        switch self {
        case .cramped: 20
        case .roomy: 45
        case .vast: 125
        default: nil
        }
    }

    /// Greatest number of 5-foot squares that a facility of this size covers, or `nil` if the size is not known.
    var squares: Int? {
        switch self {
        case .cramped: 4
        case .roomy: 16
        case .vast: 36
        default: nil
        }
    }
}
