//
//  Item+Age.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// Age of technology that an item belongs to.
    ///
    /// Ages are ordered from the first to the last.
    enum Age: String, CaseIterable, Codable, Sendable {
        /// Age of the first firearms, such as muskets.
        case renaissance

        /// Age of the present day.
        case modern

        /// Age that is yet to come.
        case futuristic
    }
}

extension Item.Age: Comparable {
    /// Compares by the order of the cases.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
