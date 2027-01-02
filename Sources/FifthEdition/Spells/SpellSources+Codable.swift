//
//  SpellSources+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

extension SpellSources: Codable {
    public init(from decoder: any Decoder) throws {
        // Spells are keyed by source, and then by name.
        let container = try decoder.singleValueContainer()
        spells = try container.decode([String: [String: Classes]].self)
            .reduce(into: [UID: Classes]()) { spells, element in
                for (name, classes) in element.value {
                    spells[UID(name, source: element.key)] = classes
                }
            }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(spells.reduce(into: [String: [String: Classes]]()) { sources, element in
            sources[element.key.source, default: [:]][element.key.name] = element.value
        })
    }
}

extension SpellSources.Classes: Codable {
    enum CodingKeys: String, CodingKey {
        case classes = "class"
        case classVariants = "classVariant"

        /// Added by FifthEdition, and not part of the schema.
        case subclasses = "_subclasses"
        case species = "_species"
        case backgrounds = "_backgrounds"
        case feats = "_feats"
        case optionalFeatures = "_optionalFeatures"
        case groups = "_groups"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        classes = try container.decodeIfPresent(Set<SpellSources.SpellClass>.self, forKey: .classes) ?? []
        classVariants = try container.decodeIfPresent(
            Set<SpellSources.SpellClass>.self,
            forKey: .classVariants,
        ) ?? []
        subclasses = try container.decodeIfPresent(
            Set<SpellSources.SpellSubclass>.self,
            forKey: .subclasses,
        ) ?? []
        species = try container.decodeIfPresent(Set<SpellSources.SpellSpecies>.self, forKey: .species) ?? []
        backgrounds = try container.decodeIfPresent(Set<UID>.self, forKey: .backgrounds) ?? []
        feats = try container.decodeIfPresent(Set<UID>.self, forKey: .feats) ?? []
        optionalFeatures = try container.decodeIfPresent(
            Set<SpellSources.SpellOptionalFeature>.self,
            forKey: .optionalFeatures,
        ) ?? []
        groups = try container.decodeIfPresent(Set<UID>.self, forKey: .groups) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(!classes.isEmpty ? classes : nil, forKey: .classes)
        try container.encodeIfPresent(!classVariants.isEmpty ? classVariants : nil, forKey: .classVariants)
        try container.encodeIfPresent(!subclasses.isEmpty ? subclasses : nil, forKey: .subclasses)
        try container.encodeIfPresent(!species.isEmpty ? species : nil, forKey: .species)
        try container.encodeIfPresent(!backgrounds.isEmpty ? backgrounds : nil, forKey: .backgrounds)
        try container.encodeIfPresent(!feats.isEmpty ? feats : nil, forKey: .feats)
        try container.encodeIfPresent(!optionalFeatures.isEmpty ? optionalFeatures : nil, forKey: .optionalFeatures)
        try container.encodeIfPresent(!groups.isEmpty ? groups : nil, forKey: .groups)
    }
}

extension SpellSources.SpellClass: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case addedIn = "definedInSource"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
        addedIn = try container.decodeIfPresent(String.self, forKey: .addedIn)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(addedIn, forKey: .addedIn)
    }
}
