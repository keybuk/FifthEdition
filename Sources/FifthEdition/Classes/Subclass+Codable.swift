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
        case versions = "_versions"
        case hasFluff
        case hasFluffImages
        // TODO: fluff.
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case copy = "_copy"

        // Used by homebrew.
        case spellList = "subclassSpells"
        case subSubclassSpellLists = "subSubclassSpells"

        // Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case versionIdentifiers = "_versionIdentifiers"
        case versionOf = "_versionOf"
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, startingFrom: nil)
    }

    /// Decodes what a subclass writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the subclass.
    ///   - parent: Subclass that a copy or version starts from, or `nil` when the subclass is neither. A version may
    ///     leave out its class, which it takes from the parent, and its short name, which is then the same as its name.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let identifier = if let parent {
            try Identifier(from: decoder, inheriting: parent.characterClass)
        } else {
            try Identifier(from: decoder)
        }
        name = try container.decode(String.self, forKey: .name)
        shortName = identifier.shortName
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        source = identifier.source
        characterClass = identifier.characterClass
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
        versions = try container.decodeIfPresent([Identifier].self, forKey: .versionIdentifiers)
            ?? VersionElement.elements(from: decoder).map { element in
                try Identifier(from: element.decoder, inheriting: identifier.characterClass)
            }
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        spellList = try container.decodeIfPresent(Set<SpellListItem>.self, forKey: .spellList) ?? []
        subSubclassSpellLists = try container.decodeIfPresent(
            [String: Set<SpellListItem>].self,
            forKey: .subSubclassSpellLists,
        ) ?? [:]
        copyOf = try container.decodeIfPresent(Identifier.self, forKey: .copyOf)
        versionOf = try container.decodeIfPresent(Identifier.self, forKey: .versionOf)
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
        try container.encodeIfPresent(!spellList.isEmpty ? spellList : nil, forKey: .spellList)
        try container.encodeIfPresent(
            !subSubclassSpellLists.isEmpty ? subSubclassSpellLists : nil,
            forKey: .subSubclassSpellLists,
        )
        try container.encodeIfPresent(copyOf, forKey: .copyOf)
        try container.encodeIfPresent(!versions.isEmpty ? versions : nil, forKey: .versionIdentifiers)
        try container.encodeIfPresent(versionOf, forKey: .versionOf)
    }
}

private extension Subclass.Identifier {
    /// Decodes the identifier of a subclass that may be a version of another.
    /// - Parameters:
    ///   - decoder: Decoder for the subclass.
    ///   - characterClass: Class of the subclass that it starts from, for a version that states none.
    /// - Throws: `DecodingError` when the subclass has no name or source.
    init(from decoder: any Decoder, inheriting characterClass: UID) throws {
        // {"name": "Path of the Berserker; Unarmed", "source": "HB"}
        let container = try decoder.container(keyedBy: Subclass.CodingKeys.self)

        // The short name of the parent would give both the same identifier.
        shortName = try container.decodeIfPresent(String.self, forKey: .shortName)
            ?? container.decode(String.self, forKey: .name)
        self.characterClass = try UID(
            container.decodeIfPresent(String.self, forKey: .className) ?? characterClass.name,
            source: container.decodeIfPresent(String.self, forKey: .classSource) ?? characterClass.source,
        )
        source = try container.decode(String.self, forKey: .source)
    }
}
