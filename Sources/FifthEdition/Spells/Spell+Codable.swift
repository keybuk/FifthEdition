//
//  Spell+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

extension Spell: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case alias
        case level
        case school
        case subschools
        case meta
        case castingTime = "time"
        case range
        case components
        case duration
        case entries
        case entriesHigherLevel
        case source
        case page
        case additionalSources
        case otherSources
        case referenceSources
        case reprintedAs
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
        case isLegacy = "legacy"
        case leveledDice = "scalingLevelDice"
        case hasFluff
        case hasFluffImages
        case srd
        case srd52
        case basicRules
        case basicRules2024
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case edition = "_edition"
    }

    enum ComponentCodingKeys: String, CodingKey {
        case verbal = "v"
        case somatic = "s"
        case material = "m"
        case royalty = "r"
    }

    enum MetaCodingKeys: String, CodingKey {
        case canBeRitual = "ritual"
        case isTechnomagic = "technomagic"
    }

    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, startingFrom: nil)
    }

    /// Decodes what a spell writes for itself.
    /// - Parameters:
    ///   - decoder: Decoder for the spell.
    ///   - parent: Spell that a copy starts from, or `nil` when the spell is not a copy. The copy takes the properties
    ///     that every spell must have from it.
    /// - Throws: `DecodingError` when the data is not valid.
    init(from decoder: any Decoder, startingFrom parent: Self?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        name = try container.decode(String.self, forKey: .name)
        alias = try container.decodeIfPresent(Set<String>.self, forKey: .alias) ?? []
        level = try container.decodeIfPresent(Int.self, forKey: .level)
            ?? parent?.level
            ?? container.decode(Int.self, forKey: .level)
        school = try container.decodeIfPresent(SpellSchool.self, forKey: .school, configuration: .tag)
            ?? parent?.school
            ?? container.decode(SpellSchool.self, forKey: .school, configuration: .tag)
        subschools = try container.decodeIfPresent(Set<SpellSchool.Subschool>.self, forKey: .subschools) ?? []

        // Flags are held in a nested object.
        if container.contains(.meta) {
            let metaContainer = try container.nestedContainer(keyedBy: MetaCodingKeys.self, forKey: .meta)
            canBeRitual = try metaContainer.decodeIfPresent(Bool.self, forKey: .canBeRitual) ?? false
            isTechnomagic = try metaContainer.decodeIfPresent(Bool.self, forKey: .isTechnomagic) ?? false
        } else {
            canBeRitual = false
            isTechnomagic = false
        }

        castingTime = try container.decodeIfPresent(Set<ActivationTime>.self, forKey: .castingTime)
            ?? parent?.castingTime
            ?? container.decode(Set<ActivationTime>.self, forKey: .castingTime)
        range = try container.decodeIfPresent(EffectRange.self, forKey: .range)
            ?? parent?.range
            ?? container.decode(EffectRange.self, forKey: .range)

        // Each component is a property of a nested object.
        components = []
        if container.contains(.components) {
            let componentsContainer = try container.nestedContainer(
                keyedBy: ComponentCodingKeys.self,
                forKey: .components,
            )
            if try componentsContainer.decodeIfPresent(Bool.self, forKey: .verbal) ?? false {
                components.insert(.verbal)
            }
            if try componentsContainer.decodeIfPresent(Bool.self, forKey: .somatic) ?? false {
                components.insert(.somatic)
            }
            if let material = try componentsContainer.decodeIfPresent(Component.Material.self, forKey: .material) {
                components.insert(.material(material))
            }
            if try componentsContainer.decodeIfPresent(Bool.self, forKey: .royalty) ?? false {
                components.insert(.royalty)
            }
        }

        duration = try container.decodeIfPresent(Set<EffectDuration>.self, forKey: .duration)
            ?? parent?.duration
            ?? container.decode(Set<EffectDuration>.self, forKey: .duration)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries)
            ?? parent?.entries
            ?? container.decode([Entry].self, forKey: .entries)
        entriesHigherLevel = try container.decodeIfPresent([Entry].self, forKey: .entriesHigherLevel) ?? []
        source = try container.decode(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        additionalSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .additionalSources) ?? []
        otherSources = try container.decodeIfPresent(Set<Citation>.self, forKey: .otherSources) ?? []
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs) ?? []
        damageInflict = try container.decodeIfPresent(Set<Damage>.self, forKey: .damageInflict) ?? []
        damageResist = try container.decodeIfPresent(Set<Damage>.self, forKey: .damageResist) ?? []
        damageImmune = try container.decodeIfPresent(Set<Damage>.self, forKey: .damageImmune) ?? []
        damageVulnerable = try container.decodeIfPresent(Set<Damage>.self, forKey: .damageVulnerable) ?? []
        conditionInflict = try container.decodeIfPresent(Set<Condition>.self, forKey: .conditionInflict) ?? []
        conditionImmune = try container.decodeIfPresent(Set<Condition>.self, forKey: .conditionImmune) ?? []
        savingThrow = try container.decodeIfPresent(Set<Ability>.self, forKey: .savingThrow) ?? []
        abilityCheck = try container.decodeIfPresent(Set<Ability>.self, forKey: .abilityCheck) ?? []
        spellAttack = try container.decodeIfPresent(
            Set<SpellAttack>.self,
            forKey: .spellAttack,
            configuration: .tag,
        ) ?? []
        areaTags = try container.decodeIfPresent(Set<AreaTag>.self, forKey: .areaTags, configuration: .tag) ?? []
        miscTags = try container.decodeIfPresent(Set<SpellMiscTag>.self, forKey: .miscTags, configuration: .tag) ?? []
        affectsCreatureType = try container.decodeIfPresent(
            Set<CreatureType>.self,
            forKey: .affectsCreatureType,
        ) ?? []
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy) ?? false

        // A single set of dice is given as an object, rather than as an array of one.
        if let value = try? container.decodeIfPresent(LeveledDice.self, forKey: .leveledDice) {
            leveledDice = [value]
        } else {
            leveledDice = try container.decodeIfPresent(
                [LeveledDice].self,
                forKey: .leveledDice,
            ) ?? []
        }

        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
        srd = try container.decodeIfPresent(Reference.self, forKey: .srd)
        srd52 = try container.decodeIfPresent(Reference.self, forKey: .srd52)
        basicRules = try container.decodeIfPresent(Reference.self, forKey: .basicRules)
        basicRules2024 = try container.decodeIfPresent(Reference.self, forKey: .basicRules2024)
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)
        _edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)

        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encode(level, forKey: .level)
        try container.encode(school, forKey: .school, configuration: .tag)
        try container.encodeIfPresent(!subschools.isEmpty ? subschools : nil, forKey: .subschools)

        if canBeRitual || isTechnomagic {
            var metaContainer = container.nestedContainer(keyedBy: MetaCodingKeys.self, forKey: .meta)
            try metaContainer.encodeIfPresent(canBeRitual ? true : nil, forKey: .canBeRitual)
            try metaContainer.encodeIfPresent(isTechnomagic ? true : nil, forKey: .isTechnomagic)
        }

        try container.encode(castingTime, forKey: .castingTime)
        try container.encode(range, forKey: .range)

        if !components.isEmpty {
            var componentsContainer = container.nestedContainer(
                keyedBy: ComponentCodingKeys.self,
                forKey: .components,
            )
            for component in components {
                switch component {
                case .verbal: try componentsContainer.encode(true, forKey: .verbal)
                case .somatic: try componentsContainer.encode(true, forKey: .somatic)
                case let .material(material): try componentsContainer.encode(material, forKey: .material)
                case .royalty: try componentsContainer.encode(true, forKey: .royalty)
                }
            }
        }

        try container.encode(duration, forKey: .duration)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(
            !entriesHigherLevel.isEmpty ? entriesHigherLevel : nil,
            forKey: .entriesHigherLevel,
        )
        try container.encode(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(!additionalSources.isEmpty ? additionalSources : nil, forKey: .additionalSources)
        try container.encodeIfPresent(!otherSources.isEmpty ? otherSources : nil, forKey: .otherSources)
        try container.encodeIfPresent(!referenceSources.isEmpty ? referenceSources : nil, forKey: .referenceSources)
        try container.encodeIfPresent(!reprintedAs.isEmpty ? reprintedAs : nil, forKey: .reprintedAs)
        try container.encodeIfPresent(!damageInflict.isEmpty ? damageInflict : nil, forKey: .damageInflict)
        try container.encodeIfPresent(!damageResist.isEmpty ? damageResist : nil, forKey: .damageResist)
        try container.encodeIfPresent(!damageImmune.isEmpty ? damageImmune : nil, forKey: .damageImmune)
        try container.encodeIfPresent(!damageVulnerable.isEmpty ? damageVulnerable : nil, forKey: .damageVulnerable)
        try container.encodeIfPresent(!conditionInflict.isEmpty ? conditionInflict : nil, forKey: .conditionInflict)
        try container.encodeIfPresent(!conditionImmune.isEmpty ? conditionImmune : nil, forKey: .conditionImmune)
        try container.encodeIfPresent(!savingThrow.isEmpty ? savingThrow : nil, forKey: .savingThrow)
        try container.encodeIfPresent(!abilityCheck.isEmpty ? abilityCheck : nil, forKey: .abilityCheck)
        try container.encodeIfPresent(
            !spellAttack.isEmpty ? spellAttack : nil,
            forKey: .spellAttack,
            configuration: .tag,
        )
        try container.encodeIfPresent(!areaTags.isEmpty ? areaTags : nil, forKey: .areaTags, configuration: .tag)
        try container.encodeIfPresent(!miscTags.isEmpty ? miscTags : nil, forKey: .miscTags, configuration: .tag)
        try container.encodeIfPresent(
            !affectsCreatureType.isEmpty ? affectsCreatureType : nil,
            forKey: .affectsCreatureType,
        )
        try container.encodeIfPresent(isLegacy ? true : nil, forKey: .isLegacy)

        if leveledDice.count == 1 {
            try container.encode(leveledDice[0], forKey: .leveledDice)
        } else {
            try container.encodeIfPresent(
                !leveledDice.isEmpty ? leveledDice : nil,
                forKey: .leveledDice,
            )
        }

        try container.encodeIfPresent(hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(srd, forKey: .srd)
        try container.encodeIfPresent(srd52, forKey: .srd52)
        try container.encodeIfPresent(basicRules, forKey: .basicRules)
        try container.encodeIfPresent(basicRules2024, forKey: .basicRules2024)
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(_edition, forKey: .edition)
    }
}

extension Spell.LeveledDice: Codable {
    enum CodingKeys: String, CodingKey {
        case label
        case scaling
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        label = try container.decodeIfPresent(String.self, forKey: .label)
        scaling = try container.decodeIfPresent([Int: Dice].self, forKey: .scaling) ?? [:]
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(label, forKey: .label)
        try container.encodeIfPresent(!scaling.isEmpty ? scaling : nil, forKey: .scaling)
    }
}
