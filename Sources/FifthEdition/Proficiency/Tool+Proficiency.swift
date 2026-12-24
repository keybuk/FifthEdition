//
//  Tool+Proficiency.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Tool: ProficiencyValue {
    /// Group of tools that a player may choose any of.
    public enum ProficiencyGroup: String, CaseIterable, Sendable {
        /// Any tool.
        case any

        /// Any artisan's tools.
        case artisansTools = "anyArtisansTool"

        /// Any gaming set.
        case gamingSet = "anyGamingSet"

        /// Any musical instrument.
        case musicalInstrument = "anyMusicalInstrument"
    }

    /// Initialize from the name of the tool.
    /// - Parameter proficiencyName: Name of the tool.
    public init?(proficiencyName: String) {
        self.init(rawValue: proficiencyName)
    }

    /// Name of the tool.
    public var proficiencyName: String {
        rawValue
    }
}
