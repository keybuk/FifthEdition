//
//  LegendaryGroup+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension LegendaryGroup: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case source
        case page
        case additionalSources
        case lairActions
        case regionalEffects
        case mythicEncounter
        case versions = "_versions"
        case copy = "_copy"

        // Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case versionUIDs = "_versionUIDs"
        case versionOf = "_versionOf"
        case edition = "_edition"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        additionalSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .additionalSources) ?? []
        lairActions = try container.decodeIfPresent([Entry].self, forKey: .lairActions) ?? []
        regionalEffects = try container.decodeIfPresent([Entry].self, forKey: .regionalEffects) ?? []
        mythicEncounter = try container.decodeIfPresent([Entry].self, forKey: .mythicEncounter) ?? []
        versions = try container.decodeIfPresent([UID].self, forKey: .versionUIDs)
            ?? VersionElement.elements(from: decoder).map { try $0.uid(in: source) }
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        versionOf = try container.decodeIfPresent(UID.self, forKey: .versionOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!additionalSources.isEmpty ? additionalSources : nil, forKey: .additionalSources)
        try container.encodeIfPresent(!lairActions.isEmpty ? lairActions : nil, forKey: .lairActions)
        try container.encodeIfPresent(!regionalEffects.isEmpty ? regionalEffects : nil, forKey: .regionalEffects)
        try container.encodeIfPresent(!mythicEncounter.isEmpty ? mythicEncounter : nil, forKey: .mythicEncounter)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(!versions.isEmpty ? versions : nil, forKey: .versionUIDs, configuration: .object)
        try container.encodeIfPresent(versionOf, forKey: .versionOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}
