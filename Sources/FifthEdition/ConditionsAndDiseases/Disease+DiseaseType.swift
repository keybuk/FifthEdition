//
//  Disease+DiseaseType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

public extension Disease {
    /// Type of disease.
    enum DiseaseType: String, CaseIterable, Codable, Sendable {
        /// Contagion of magical origin.
        case magicalContagion = "Magical Contagion"
    }
}
