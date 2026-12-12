//
//  Spell+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//
//  Derived from schema/site/spells/spells.json
//  Version: 1.9.29

extension Spell {
    enum CodingKeys: String, CodingKey {
        case name
        case alias
        case source
        case page
        case otherSources
        case referenceSources
        case additionalSources
        case inSrd = "srd"
        case inSrd52 = "srd52"
        case inBasicRules = "basicRules"
        case inBasicRules2024 = "basicRules2024"
        case isLegacy = "legacy"
        case reprintedAs
        case level
        case school
        case subschools
        case properties = "meta"
        case time
        case range
        case components
        case duration
        case entries
        case entriesHigherLevel
        case scalingLevelDice
        case damageInflict
        case damageResist
        case damageImmune
        case damageVulnerable
        case conditionInflict
        case conditionImmune
        case savingThrow
        case abilityCheck
        case spellAttack
        case areaTags
        case miscTags
        case affectsCreatureType
        case hasFluff
        case hasFluffImages
    }
}

public extension Spell {
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent([String].self, forKey: .alias)

        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        otherSources = try container.decodeIfPresent(Set<Source>.self, forKey: .otherSources)
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources)
        additionalSources = try container.decodeIfPresent(Set<Source>.self, forKey: .additionalSources)
        inSrd = try container.decodeIfPresent(SrdReference.self, forKey: .inSrd)
        inSrd52 = try container.decodeIfPresent(SrdReference.self, forKey: .inSrd52)
        inBasicRules = try container.decodeIfPresent(Bool.self, forKey: .inBasicRules)
        inBasicRules2024 = try container.decodeIfPresent(Bool.self, forKey: .inBasicRules2024)
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy)

        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs)

        level = try container.decode(Int.self, forKey: .level)
        school = try container.decode(Tagged<SpellSchool>.self, forKey: .school).value
        subschools = try container.decodeIfPresent(Set<Subschool>.self, forKey: .subschools)
        properties = try container.decodeIfPresent(Properties.self, forKey: .properties)

        time = try container.decode([ActivationTime].self, forKey: .time)
        range = try container.decode(Range.self, forKey: .range)
        components = try container.decodeIfPresent(Components.self, forKey: .components)
        duration = try container.decode([EffectDuration].self, forKey: .duration)

        entries = try container.decode([Entry].self, forKey: .entries)
        entriesHigherLevel = try container.decodeIfPresent([Entry].self, forKey: .entriesHigherLevel)

        if let value = try? container.decodeIfPresent(ScalingLevelDice.self, forKey: .scalingLevelDice) {
            scalingLevelDice = [value]
        } else {
            scalingLevelDice = try container.decodeIfPresent([ScalingLevelDice].self, forKey: .scalingLevelDice)
        }

        damageInflict = try container.decodeIfPresent(Set<DamageType>.self, forKey: .damageInflict)
        damageResist = try container.decodeIfPresent(Set<DamageType>.self, forKey: .damageResist)
        damageImmune = try container.decodeIfPresent(Set<DamageType>.self, forKey: .damageImmune)
        damageVulnerable = try container.decodeIfPresent(Set<DamageType>.self, forKey: .damageVulnerable)
        conditionInflict = try container.decodeIfPresent(Set<Condition>.self, forKey: .conditionInflict)
        conditionImmune = try container.decodeIfPresent(Set<Condition>.self, forKey: .conditionImmune)
        savingThrow = try container.decodeIfPresent(Set<SavingThrow>.self, forKey: .savingThrow)
        abilityCheck = try container.decodeIfPresent(Set<SavingThrow>.self, forKey: .abilityCheck)
        spellAttack = try container.decodeIfPresent(TagSet<SpellAttack>.self, forKey: .spellAttack)
        areaTags = try container.decodeIfPresent(TagSet<AreaTag>.self, forKey: .areaTags)
        miscTags = try container.decodeIfPresent(TagSet<SpellMiscTag>.self, forKey: .miscTags)
        affectsCreatureType = try container.decodeIfPresent(Set<CreatureType>.self, forKey: .affectsCreatureType)

        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff)
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages)
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(alias, forKey: .alias)

        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(otherSources, forKey: .otherSources)
        try container.encodeIfPresent(referenceSources, forKey: .referenceSources)
        try container.encodeIfPresent(additionalSources, forKey: .additionalSources)
        try container.encodeIfPresent(inSrd, forKey: .inSrd)
        try container.encodeIfPresent(inSrd52, forKey: .inSrd52)
        try container.encodeIfPresent(inBasicRules, forKey: .inBasicRules)
        try container.encodeIfPresent(inBasicRules2024, forKey: .inBasicRules2024)
        try container.encodeIfPresent(isLegacy, forKey: .isLegacy)

        try container.encodeIfPresent(reprintedAs, forKey: .reprintedAs)

        try container.encode(level, forKey: .level)
        try container.encode(Tagged(school), forKey: .school)
        try container.encodeIfPresent(subschools, forKey: .subschools)
        try container.encodeIfPresent(properties, forKey: .properties)

        try container.encode(time, forKey: .time)
        try container.encode(range, forKey: .range)
        try container.encodeIfPresent(components, forKey: .components)
        try container.encode(duration, forKey: .duration)

        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(entriesHigherLevel, forKey: .entriesHigherLevel)

        if let scalingLevelDice, scalingLevelDice.count == 1 {
            try container.encode(scalingLevelDice[0], forKey: .scalingLevelDice)
        } else {
            try container.encodeIfPresent(scalingLevelDice, forKey: .scalingLevelDice)
        }

        try container.encodeIfPresent(damageInflict, forKey: .damageInflict)
        try container.encodeIfPresent(damageResist, forKey: .damageResist)
        try container.encodeIfPresent(damageImmune, forKey: .damageImmune)
        try container.encodeIfPresent(damageVulnerable, forKey: .damageVulnerable)
        try container.encodeIfPresent(conditionInflict, forKey: .conditionInflict)
        try container.encodeIfPresent(conditionImmune, forKey: .conditionImmune)
        try container.encodeIfPresent(savingThrow, forKey: .savingThrow)
        try container.encodeIfPresent(abilityCheck, forKey: .abilityCheck)
        try container.encodeIfPresent(spellAttack, forKey: .spellAttack)
        try container.encodeIfPresent(areaTags, forKey: .areaTags)
        try container.encodeIfPresent(miscTags, forKey: .miscTags)
        try container.encodeIfPresent(affectsCreatureType, forKey: .affectsCreatureType)

        try container.encodeIfPresent(hasFluff, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages, forKey: .hasFluffImages)
    }
}

extension Spell.Components {
    enum CodingKeys: String, CodingKey {
        case isVerbal = "v"
        case isSomatic = "s"
        case material = "m"
        case isRoyalty = "r"
    }
}

extension Spell.Components.Material: Codable {
    enum CodingKeys: String, CodingKey {
        case text
        case cost
        case consume
    }

    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(Bool.self) {
            self = .required(value)
        } else if let value = try? decoder.singleValueContainer().decode(String.self) {
            self = .text(value)
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self = try .detail(
                container.decode(String.self, forKey: .text),
                cost: container.decodeIfPresent(Int.self, forKey: .cost),
                consume: container.decodeIfPresent(Consume.self, forKey: .consume),
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .required(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .text(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .detail(text, cost, consume):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(text, forKey: .text)
            try container.encodeIfPresent(cost, forKey: .cost)
            try container.encodeIfPresent(consume, forKey: .consume)
        }
    }
}

extension Spell.Components.Material.Consume: Codable {
    static let optionalValue = "optional"

    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(Bool.self) {
            self = .consumed(value)
        } else {
            let value = try container.decode(String.self)
            guard value == Self.optionalValue else {
                throw DecodingError.dataCorruptedError(
                    in: container,
                    debugDescription: "Unknown consume value: \(value)",
                )
            }
            self = .optional
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case let .consumed(value): try container.encode(value)
        case .optional: try container.encode(Self.optionalValue)
        }
    }
}

extension Spell.Properties {
    enum CodingKeys: String, CodingKey {
        case isRitual = "ritual"
        case isTechnomagic = "technomagic"
    }
}

extension Spell.Range.Distance {
    enum CodingKeys: String, CodingKey {
        case unit = "type"
        case amount
    }
}
