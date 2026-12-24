//
//  Language+Proficiency.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Language: ProficiencyValue {
    /// Group of languages that a player may choose any of.
    public enum ProficiencyGroup: String, CaseIterable, Sendable {
        /// Any language.
        case any

        /// Any exotic language.
        case exotic = "anyExotic"

        /// Any rare language.
        case rare = "anyRare"

        /// Any standard language.
        case standard = "anyStandard"
    }

    /// Initialize from the name of the language.
    /// - Parameter proficiencyName: Name of the language.
    public init?(proficiencyName: String) {
        self.init(rawValue: proficiencyName)
    }

    /// Name of the language.
    public var proficiencyName: String {
        rawValue
    }
}
