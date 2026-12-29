//
//  OptionalFeatureType+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension OptionalFeatureType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(OptionalFeatureType, String)] = [
        (.alchemicalFormula, "AF"),
        (.arcaneShot, "AS"),
        (.arcaneShotV1, "AS:V1-UA"),
        (.arcaneShotV2, "AS:V2-UA"),
        (.artificerInfusion, "AI"),
        (.bardFightingStyle, "FS:B"),
        (.battleMasterManeuver, "MV:B"),
        (.cavalierManeuver, "MV:C2-UA"),
        (.eldritchInvocation, "EI"),
        (.elementalDiscipline, "ED"),
        (.fighterFightingStyle, "FS:F"),
        (.maneuver, "MV"),
        (.metamagic, "MM"),
        (.onomancyResonant, "OR"),
        (.pactBoon, "PB"),
        (.paladinFightingStyle, "FS:P"),
        (.rangerFightingStyle, "FS:R"),
        (.renownPerk, "RP"),
        (.rune, "RN"),
        (.travelersTrick, "TT"),
        (.other, "OTH"),
    ]
}

public extension OptionalFeatureType {
    init(from decoder: any Decoder, configuration _: TagCodingConfiguration) throws {
        let container = try decoder.singleValueContainer()
        let tag = try container.decode(String.self)

        // Homebrew has types of its own, which are known only by their tag.
        self = Self.value(for: tag) ?? Self(rawValue: tag)
    }

    func encode(to encoder: any Encoder, configuration _: TagCodingConfiguration) throws {
        var container = encoder.singleValueContainer()
        try container.encode(Self.tag(for: self) ?? rawValue)
    }
}
