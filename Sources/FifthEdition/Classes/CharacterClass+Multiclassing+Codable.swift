//
//  CharacterClass+Multiclassing+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension CharacterClass.Multiclassing: Codable {
    enum CodingKeys: String, CodingKey {
        case requirements
        case proficienciesGained
        case entries
        case otherRequirements = "requirementsSpecial"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        requirements = try container.decodeIfPresent(CharacterClass.Requirements.self, forKey: .requirements)
        proficienciesGained = try container.decodeIfPresent(
            CharacterClass.StartingProficiencies.self,
            forKey: .proficienciesGained,
        )
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        otherRequirements = try container.decodeIfPresent(String.self, forKey: .otherRequirements)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(requirements, forKey: .requirements)
        try container.encodeIfPresent(proficienciesGained, forKey: .proficienciesGained)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(otherRequirements, forKey: .otherRequirements)
    }
}
