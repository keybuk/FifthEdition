//
//  CharacterClass+Feature+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension CharacterClass.Feature: Codable {
    enum CodingKeys: String, CodingKey {
        case identifier = "classFeature"
        case gainsSubclassFeature = "gainSubclassFeature"
        case hasContent = "gainSubclassFeatureHasContent"
        case tableDisplayName
    }

    public init(from decoder: any Decoder) throws {
        // "Rage|Barbarian|XPHB|1"
        if let container = try? decoder.singleValueContainer(), (try? container.decode(String.self)) != nil {
            identifier = try container.decode(ClassFeature.Identifier.self)
            return
        }

        // {"classFeature": "Barbarian Subclass|Barbarian|XPHB|3", "gainSubclassFeature": true}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        identifier = try container.decode(ClassFeature.Identifier.self, forKey: .identifier)
        let gainsSubclassFeature = try container.decodeIfPresent(Bool.self, forKey: .gainsSubclassFeature) ?? false
        let hasContent = try container.decodeIfPresent(Bool.self, forKey: .hasContent) ?? false
        subclassGain = switch (gainsSubclassFeature, hasContent) {
        case (true, true): .additional
        case (true, false): .placeholder
        case (false, _): nil
        }
        tableDisplayName = try container.decodeIfPresent(String.self, forKey: .tableDisplayName)
    }

    public func encode(to encoder: any Encoder) throws {
        // A feature with nothing more to say about it is coded as a string.
        if subclassGain == nil, tableDisplayName == nil {
            var container = encoder.singleValueContainer()
            try container.encode(identifier)
            return
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(identifier, forKey: .identifier)
        try container.encodeIfPresent(subclassGain != nil ? true : nil, forKey: .gainsSubclassFeature)
        try container.encodeIfPresent(subclassGain == .additional ? true : nil, forKey: .hasContent)
        try container.encodeIfPresent(tableDisplayName, forKey: .tableDisplayName)
    }
}
