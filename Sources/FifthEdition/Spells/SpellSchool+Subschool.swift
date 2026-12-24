//
//  SpellSchool+Subschool.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import RawRepresentableOptions

public extension SpellSchool {
    /// Category within a school of magic.
    @RawRepresentableOptions
    struct Subschool: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Contaminated magic.
        public static var contaminated: Self
    }
}

extension SpellSchool.Subschool: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        // Names from other sources may be capitalized.
        if lhs.rawValue.lowercased() != rhs.rawValue.lowercased() {
            lhs.rawValue.lowercased() < rhs.rawValue.lowercased()
        } else {
            lhs.rawValue < rhs.rawValue
        }
    }
}
