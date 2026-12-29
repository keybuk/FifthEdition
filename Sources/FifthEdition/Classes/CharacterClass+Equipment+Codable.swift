//
//  CharacterClass+Equipment+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension CharacterClass.Equipment: Codable {
    enum CodingKeys: String, CodingKey {
        case isInAdditionToBackground = "additionalFromBackground"
        case items = "default"
        case entries
        case options = "defaultData"
        case goldAlternative
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        isInAdditionToBackground = try container.decodeIfPresent(Bool.self, forKey: .isInAdditionToBackground) ?? false
        items = try container.decodeIfPresent([String].self, forKey: .items) ?? []
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        options = try container.decodeIfPresent([StartingEquipment].self, forKey: .options) ?? []
        goldAlternative = try container.decodeIfPresent(String.self, forKey: .goldAlternative)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(isInAdditionToBackground ? true : nil, forKey: .isInAdditionToBackground)
        try container.encodeIfPresent(!items.isEmpty ? items : nil, forKey: .items)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(!options.isEmpty ? options : nil, forKey: .options)
        try container.encodeIfPresent(goldAlternative, forKey: .goldAlternative)
    }
}
