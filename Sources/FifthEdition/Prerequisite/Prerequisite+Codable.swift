//
//  Prerequisite+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Prerequisite: Codable {
    enum CodingKeys: String, CodingKey {
        case level
        case pact
        case patron
        case spells = "spell"
        case feats = "feat"
        case featCategories = "featCategory"
        case exclusiveFeatCategories = "exclusiveFeatCategory"
        case optionalFeatures = "optionalfeature"
        case features = "feature"
        case items = "item"
        case itemTypes = "itemType"
        case itemProperties = "itemProperty"
        case other
        case otherSummary
        case species = "race"
        case backgrounds = "background"
        case abilities = "ability"
        case spellcasting
        case spellcastingOrPactMagic = "spellcasting2020"
        case spellcastingFeature
        case spellcastingPrepared
        case isPsionic = "psionics"
        case spellcastingFocuses = "spellcastingFocus"
        case proficiencies = "proficiency"
        case expertise
        case alignments = "alignment"
        case campaigns = "campaign"
        case cultures = "culture"
        case memberships = "membership"
        case classGroups = "group"
        case note
    }

    public init(from decoder: any Decoder) throws {
        // A prerequisite with a key that isn't known would seem to be met when it isn't, so is an error.
        let allKeys = try decoder.container(keyedBy: DynamicCodingKey.self).allKeys
        if let key = allKeys.first(where: { CodingKeys(stringValue: $0.stringValue) == nil }) {
            throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath + [key],
                                                    debugDescription: "Unknown prerequisite: \(key.stringValue)"))
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        level = try container.decodeIfPresent(Level.self, forKey: .level)
        pact = try container.decodeIfPresent(Pact.self, forKey: .pact)
        patron = try container.decodeIfPresent(Patron.self, forKey: .patron)
        spells = try container.decodeIfPresent([Spell].self, forKey: .spells) ?? []
        feats = try container.decodeIfPresent([Content].self, forKey: .feats) ?? []
        featCategories = try container.decodeIfPresent([FeatCount].self, forKey: .featCategories) ?? []
        exclusiveFeatCategories = try container.decodeIfPresent(
            Set<FeatCategory>.self,
            forKey: .exclusiveFeatCategories,
            configuration: .tag,
        ) ?? []
        optionalFeatures = try container.decodeIfPresent([Content].self, forKey: .optionalFeatures) ?? []
        features = try container.decodeIfPresent([String].self, forKey: .features) ?? []
        items = try container.decodeIfPresent([String].self, forKey: .items) ?? []
        itemTypes = try container.decodeIfPresent([Sourced<ItemType>].self, forKey: .itemTypes) ?? []

        // itemProperty is null when the item can't have any.
        itemProperties = if try container.decodeNilIfPresent(forKey: .itemProperties) {
            []
        } else {
            try container.decodeIfPresent([Sourced<ItemProperty>].self, forKey: .itemProperties)
        }

        // other is the text on its own, and otherSummary is an object that has a summary as well.
        other = if let text = try container.decodeIfPresent(String.self, forKey: .other) {
            Other(text)
        } else {
            try container.decodeIfPresent(Other.self, forKey: .otherSummary)
        }

        species = try container.decodeIfPresent([Species].self, forKey: .species) ?? []
        backgrounds = try container.decodeIfPresent([Background].self, forKey: .backgrounds) ?? []
        abilities = try container.decodeIfPresent([[Ability: Int]].self, forKey: .abilities) ?? []

        // Each kind of spellcasting has a key of its own, whose value is always true.
        for (spellcasting, key) in Spellcasting.codingKeys
            where try container.decodeIfPresent(Bool.self, forKey: key) == true
        {
            self.spellcasting = spellcasting
        }

        isPsionic = try container.decodeIfPresent(Bool.self, forKey: .isPsionic) ?? false

        // spellcastingFocus is true for any focus.
        spellcastingFocuses = if (try? container.decodeIfPresent(Bool.self, forKey: .spellcastingFocuses)) == true {
            [.any]
        } else {
            try container.decodeIfPresent(Set<SpellcastingFocus>.self, forKey: .spellcastingFocuses) ?? []
        }

        proficiencies = try container.decodeIfPresent([Proficiency].self, forKey: .proficiencies) ?? []

        // expertise is an array of one object, whose key is the kind of expertise and value is true.
        expertise = try container.decodeIfPresent([[Expertise: Bool]].self, forKey: .expertise)?.first?.keys.first

        alignments = try container.decodeIfPresent(Creature.Alignments.self, forKey: .alignments)
        campaigns = try container.decodeIfPresent(Set<Campaign>.self, forKey: .campaigns) ?? []
        cultures = try container.decodeIfPresent(Set<String>.self, forKey: .cultures) ?? []
        memberships = try container.decodeIfPresent(Set<Membership>.self, forKey: .memberships) ?? []
        classGroups = try container.decodeIfPresent(Set<ClassGroup>.self, forKey: .classGroups) ?? []
        note = try container.decodeIfPresent(String.self, forKey: .note)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(level, forKey: .level)
        try container.encodeIfPresent(pact, forKey: .pact)
        try container.encodeIfPresent(patron, forKey: .patron)
        try container.encodeIfPresent(!spells.isEmpty ? spells : nil, forKey: .spells)
        try container.encodeIfPresent(!feats.isEmpty ? feats : nil, forKey: .feats)
        try container.encodeIfPresent(!featCategories.isEmpty ? featCategories : nil, forKey: .featCategories)
        try container.encodeIfPresent(!exclusiveFeatCategories.isEmpty ? exclusiveFeatCategories : nil,
                                      forKey: .exclusiveFeatCategories,
                                      configuration: .tag)
        try container.encodeIfPresent(!optionalFeatures.isEmpty ? optionalFeatures : nil, forKey: .optionalFeatures)
        try container.encodeIfPresent(!features.isEmpty ? features : nil, forKey: .features)
        try container.encodeIfPresent(!items.isEmpty ? items : nil, forKey: .items)
        try container.encodeIfPresent(!itemTypes.isEmpty ? itemTypes : nil, forKey: .itemTypes)

        if itemProperties == [] {
            try container.encodeNil(forKey: .itemProperties)
        } else {
            try container.encodeIfPresent(itemProperties, forKey: .itemProperties)
        }

        if let other {
            if other.summary == nil {
                try container.encode(other.text, forKey: .other)
            } else {
                try container.encode(other, forKey: .otherSummary)
            }
        }

        try container.encodeIfPresent(!species.isEmpty ? species : nil, forKey: .species)
        try container.encodeIfPresent(!backgrounds.isEmpty ? backgrounds : nil, forKey: .backgrounds)
        try container.encodeIfPresent(!abilities.isEmpty ? abilities : nil, forKey: .abilities)
        for (spellcasting, key) in Spellcasting.codingKeys where self.spellcasting == spellcasting {
            try container.encode(true, forKey: key)
        }
        try container.encodeIfPresent(isPsionic ? true : nil, forKey: .isPsionic)

        if spellcastingFocuses == [.any] {
            try container.encode(true, forKey: .spellcastingFocuses)
        } else {
            try container.encodeIfPresent(!spellcastingFocuses.isEmpty ? spellcastingFocuses : nil,
                                          forKey: .spellcastingFocuses)
        }

        try container.encodeIfPresent(!proficiencies.isEmpty ? proficiencies : nil, forKey: .proficiencies)
        if let expertise {
            try container.encode([[expertise: true]], forKey: .expertise)
        }
        try container.encodeIfPresent(alignments, forKey: .alignments)
        try container.encodeIfPresent(!campaigns.isEmpty ? campaigns : nil, forKey: .campaigns)
        try container.encodeIfPresent(!cultures.isEmpty ? cultures : nil, forKey: .cultures)
        try container.encodeIfPresent(!memberships.isEmpty ? memberships : nil, forKey: .memberships)
        try container.encodeIfPresent(!classGroups.isEmpty ? classGroups : nil, forKey: .classGroups)
        try container.encodeIfPresent(note, forKey: .note)
    }
}

extension Prerequisite.Content: Codable {
    public init(from decoder: any Decoder) throws {
        // Value is a string holding the name, optionally followed by the source, and then by the name to print.
        let container = try decoder.singleValueContainer()
        let parts = try container.decode(String.self).split(separator: "|", omittingEmptySubsequences: false)
        uid = UID(String(parts[0]), source: parts.count > 1 ? String(parts[1]) : "PHB")
        displayName = if parts.count > 2 { String(parts[2]) } else { nil }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        if let displayName {
            try container.encode("\(uid.string)|\(displayName)")
        } else {
            try container.encode(uid.string)
        }
    }
}

extension Prerequisite.FeatCount: Codable {
    enum CodingKeys: String, CodingKey {
        case category
        case count
    }

    public init(from decoder: any Decoder) throws {
        // Value is the category, or an object when more than one feat of it is needed.
        if let category = try? FeatCategory(from: decoder, configuration: .tag) {
            self.category = category
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        category = try container.decode(FeatCategory.self, forKey: .category, configuration: .tag)
        count = try container.decode(Int.self, forKey: .count)
    }

    public func encode(to encoder: any Encoder) throws {
        if count == 1 {
            try category.encode(to: encoder, configuration: .tag)
        } else {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(category, forKey: .category, configuration: .tag)
            try container.encode(count, forKey: .count)
        }
    }
}

private extension Prerequisite.Spellcasting {
    /// Coding key that is true for each kind of spellcasting.
    static let codingKeys: [(Self, Prerequisite.CodingKeys)] = [
        (.any, .spellcasting),
        (.featureOrPactMagic, .spellcastingOrPactMagic),
        (.feature, .spellcastingFeature),
        (.preparation, .spellcastingPrepared),
    ]
}
