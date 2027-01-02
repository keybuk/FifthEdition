//
//  SpellSources+Classes+Coding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation

extension SpellSources.Classes {
    /// Coding keys of these as properties of a homebrew spell.
    enum SpellCodingKeys: String, CodingKey {
        case groups
        case classes
        case species = "races"
        case backgrounds
        case optionalFeatures = "optionalfeatures"
        case feats
    }

    /// Keys of the object that holds the classes.
    private enum ClassesCodingKeys: String, CodingKey {
        case classes = "fromClassList"
        case classVariants = "fromClassListVariant"
        case subclasses = "fromSubclass"
    }
}

extension SpellSources.Classes: DecodableWithConfiguration {
    public init(from decoder: any Decoder, configuration _: CodingConfiguration) throws {
        // {"name": "Codball", "classes": {"fromClassList": [{"name": "Wizard", "source": "PHB"}]}, "feats": [...]}
        let container = try decoder.container(keyedBy: SpellCodingKeys.self)
        groups = try container.decodeIfPresent(Set<UID>.self, forKey: .groups) ?? []
        if container.contains(.classes) {
            let classesContainer = try container.nestedContainer(keyedBy: ClassesCodingKeys.self, forKey: .classes)
            classes = try classesContainer.decodeIfPresent(
                Set<SpellSources.SpellClass>.self,
                forKey: .classes,
            ) ?? []
            classVariants = try classesContainer.decodeIfPresent(
                Set<SpellSources.SpellClass>.self,
                forKey: .classVariants,
            ) ?? []
            subclasses = try classesContainer.decodeIfPresent(
                Set<SpellSources.SpellSubclass>.self,
                forKey: .subclasses,
            ) ?? []
        }
        species = try container.decodeIfPresent(Set<SpellSources.SpellSpecies>.self, forKey: .species) ?? []
        backgrounds = try container.decodeIfPresent(Set<UID>.self, forKey: .backgrounds) ?? []
        optionalFeatures = try container.decodeIfPresent(
            Set<SpellSources.SpellOptionalFeature>.self,
            forKey: .optionalFeatures,
        ) ?? []
        feats = try container.decodeIfPresent(Set<UID>.self, forKey: .feats) ?? []
    }
}

extension SpellSources.Classes: EncodableWithConfiguration {
    public func encode(to encoder: any Encoder, configuration _: CodingConfiguration) throws {
        var container = encoder.container(keyedBy: SpellCodingKeys.self)
        try container.encodeIfPresent(!groups.isEmpty ? groups : nil, forKey: .groups, configuration: .object)
        if !classes.isEmpty || !classVariants.isEmpty || !subclasses.isEmpty {
            var classesContainer = container.nestedContainer(keyedBy: ClassesCodingKeys.self, forKey: .classes)
            try classesContainer.encodeIfPresent(!classes.isEmpty ? classes : nil, forKey: .classes)
            try classesContainer.encodeIfPresent(!classVariants.isEmpty ? classVariants : nil, forKey: .classVariants)
            try classesContainer.encodeIfPresent(!subclasses.isEmpty ? subclasses : nil, forKey: .subclasses)
        }
        try container.encodeIfPresent(!species.isEmpty ? species : nil, forKey: .species)
        try container.encodeIfPresent(
            !backgrounds.isEmpty ? backgrounds : nil,
            forKey: .backgrounds,
            configuration: .object,
        )
        try container.encodeIfPresent(!optionalFeatures.isEmpty ? optionalFeatures : nil, forKey: .optionalFeatures)
        try container.encodeIfPresent(!feats.isEmpty ? feats : nil, forKey: .feats, configuration: .object)
    }
}

public extension SpellSources.Classes {
    /// Configuration for coding these as properties of a spell.
    enum CodingConfiguration: Equatable, Hashable, Sendable {
        /// Code these in the object of a homebrew spell, beside the spell's own properties.
        case spell
    }
}

extension SpellSources.Classes {
    /// Adds the classes and others that have the same spell in another place.
    /// - Parameter other: Classes to add.
    mutating func formUnion(_ other: Self) {
        classes.formUnion(other.classes)
        classVariants.formUnion(other.classVariants)
        subclasses.formUnion(other.subclasses)
        species.formUnion(other.species)
        backgrounds.formUnion(other.backgrounds)
        feats.formUnion(other.feats)
        optionalFeatures.formUnion(other.optionalFeatures)
        groups.formUnion(other.groups)
    }
}
