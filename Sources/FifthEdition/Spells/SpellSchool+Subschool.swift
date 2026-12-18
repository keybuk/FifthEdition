//
//  SpellSchool+Subschool.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

public extension SpellSchool {
    /// Category within a school of magic.
    enum Subschool: String, CaseIterable, Codable, Sendable {
        /// Contaminated magic.
        case contaminated
    }
}
