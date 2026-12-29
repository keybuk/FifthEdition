//
//  Subclass+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension Subclass: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case shortName
        case alias
        case source
        case className
        case classSource
        case edition
        case hasReprint = "isReprinted"
        case reprintedAs
        case page
        case casterProgression
        case spellcastingAbility
        case cantripsKnown = "cantripProgression"
        case preparedSpellsFormula = "preparedSpells"
        case preparedSpells = "preparedSpellsProgression"
        case preparedSpellsChange
        case spellsKnown = "spellsKnownProgression"
        case fixedSpellsKnown = "spellsKnownProgressionFixed"
        case canFixedSpellsBeLowerLevel = "spellsKnownProgressionFixedAllowLowerLevel"
        case fixedSpellsKnownByLevel = "spellsKnownProgressionFixedByLevel"
        case optionalFeatures = "optionalfeatureProgression"
        case feats = "featProgression"
        case features = "subclassFeatures"
        case tableGroups = "subclassTableGroups"
        case otherSources
        case referenceSources
        case additionalSpells
        // TODO: _versions.
        case hasFluff
        case hasFluffImages
        // TODO: fluff.
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        shortName = try container.decode(String.self, forKey: .shortName)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        source = try container.decode(String.self, forKey: .source)
        characterClass = try UID(
            container.decode(String.self, forKey: .className),
            source: container.decode(String.self, forKey: .classSource),
        )
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
        hasReprint = try container.decodeIfPresent(Bool.self, forKey: .hasReprint) ?? false
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        spellcasting = try decoder.decodeValue(
            CharacterClass.Spellcasting.self,
            unless: CharacterClass.Spellcasting(),
        )
        optionalFeatures = try container.decodeIfPresent(
            [FeatureProgression<OptionalFeatureType>].self,
            forKey: .optionalFeatures,
        ) ?? []
        feats = try container.decodeIfPresent([FeatureProgression<FeatCategory>].self, forKey: .feats) ?? []
        features = try container.decodeIfPresent([SubclassFeature.Identifier].self, forKey: .features) ?? []
        tableGroups = try container.decodeIfPresent([ClassTableGroup].self, forKey: .tableGroups) ?? []
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        additionalSpells = try container.decodeIfPresent([AdditionalSpells].self, forKey: .additionalSpells) ?? []
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        copyOf = try container.decodeIfPresent(Identifier.self, forKey: .copyOf)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(shortName, forKey: .shortName)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encode(source, forKey: .source)
        try container.encode(characterClass.name, forKey: .className)
        try container.encode(characterClass.source, forKey: .classSource)
        try container.encodeIfPresent(_edition, forKey: .edition)
        try container.encodeIfPresent(hasReprint ? true : nil, forKey: .hasReprint)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(page, forKey: .page)
        try spellcasting?.encode(to: encoder)
        try container.encodeIfPresent(!optionalFeatures.isEmpty ? optionalFeatures : nil, forKey: .optionalFeatures)
        try container.encodeIfPresent(!feats.isEmpty ? feats : nil, forKey: .feats)
        try container.encodeIfPresent(!features.isEmpty ? features : nil, forKey: .features)
        try container.encodeIfPresent(!tableGroups.isEmpty ? tableGroups : nil, forKey: .tableGroups)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!additionalSpells.isEmpty ? additionalSpells : nil, forKey: .additionalSpells)
        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(copyOf, forKey: .copyOf)
    }
}
