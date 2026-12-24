//
//  HazardType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Type of a hazard.
public enum HazardType: String, CaseIterable, Sendable {
    /// Storm of magical energy.
    case eldritchStorm = "Eldritch Storm"

    /// Hazard of a place, such as extreme cold.
    case environmental = "Environmental Hazard"

    /// Hazard of no particular type.
    case general = "Hazard"

    /// Hazard that could be anywhere, whose type is not printed.
    case generic = "Generic"

    /// Hazard of the weather.
    case weather = "Weather"

    /// Hazard of the wilderness, such as quicksand.
    case wilderness = "Wilderness Hazard"
}
