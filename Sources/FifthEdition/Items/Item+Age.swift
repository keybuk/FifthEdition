//
//  Item+Age.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

public extension Item {
    /// Age of technology that an item belongs to.
    ///
    /// Homebrew may have ages of its own. The options are in order from the first age to the last.
    @RawRepresentableOptions
    struct Age: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Age of the first firearms, such as muskets.
        public static var renaissance: Self

        /// Age of the present day.
        public static var modern: Self

        /// Age that is yet to come.
        public static var futuristic: Self
    }
}

extension Item.Age: Comparable {
    /// Ages are ordered from the first to the last, and before ages from homebrew, which are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let end = allCases.count
        return (allCases.firstIndex(of: lhs) ?? end, lhs.rawValue) < (allCases.firstIndex(of: rhs) ?? end, rhs.rawValue)
    }
}
