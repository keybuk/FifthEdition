//
//  Creature+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

extension Creature: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case shortName
        case alias
        case group
        case source
        case sourceNote = "sourceSub"
        case page
        case otherSources
        case referenceSources
        case additionalSources
        case reprintedAs
        case isReprinted
        case inSrd = "srd"
        case inSrd52 = "srd52"
        case inBasicRules = "basicRules"
        case inBasicRules2024 = "basicRules2024"
        case isLegacy = "legacy"
        case level
        case size
        case sizeNote
        case type
        case typeNote
        case alignment
        case alignmentPrefix
        case armorClass = "ac"
        case hitPoints = "hp"
        case speed
        case initiative
        case str
        case dex
        case con
        case int
        case wis
        case cha
        case save
        case skill
        case tool
        case senses
        case passive
        case languages
        case proficiencyBonus = "pbNote"
        case challengeRating = "cr"
        case damageVulnerability = "vulnerable"
        case damageResistance = "resist"
        case damageImmunity = "immune"
        case conditionImmunity = "conditionImmune"
        case conditionInflict
        case conditionInflictLegendary
        case conditionInflictSpell
        case savingThrowForced
        case savingThrowForcedLegendary
        case savingThrowForcedSpell
        case damageDealt = "damageTags"
        case damageDealtLegendary = "damageTagsLegendary"
        case damageDealtSpell = "damageTagsSpell"
        case environment
        case spellcasting
        case trait
        case actionNote
        case actionHeader
        case action
        case bonusNote
        case bonusHeader
        case bonus
        case reactionNote
        case reactionHeader
        case reaction
        case legendaryGroup
        case legendaryActions
        case legendaryActionsLair
        case legendaryActionsLairCondition
        case legendaryHeader
        case legendary
        case mythicHeader
        case mythic
        case footer
        case attachedItems
        case gear
        case treasure
        case actionTags
        case languageTags
        case miscTags
        case senseTags
        case spellcastingTags
        case traitTags
        case dragonCastingColor
        case dragonAge
        case summonedBySpell
        case summonedBySpellLevel
        case summonedByClass
        case summonedScaleByPlayerLevel
        case canBeFamiliar = "familiar"
        case isNamedCreature
        case isNPC = "isNpc"
        case hasToken
        case token
        case tokenCredit
        case isTokenCustom = "tokenCustom"
        case foundryTokenScale
        case hasFluff
        case hasFluffImages
        case art = "altArt"
        case soundClip
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decodeIfPresent(String.self, forKey: .name)
        shortName = try container.decodeIfPresent(ShortName.self, forKey: .shortName)
        alias = try container.decodeIfPresent([String].self, forKey: .alias)
        group = try container.decodeIfPresent([String].self, forKey: .group)
        source = try container.decodeIfPresent(String.self, forKey: .source)
        sourceNote = try container.decodeIfPresent(String.self, forKey: .sourceNote)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        otherSources = try container.decodeIfPresent(Set<Source>.self, forKey: .otherSources)
        referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources)
        additionalSources = try container.decodeIfPresent(Set<Source>.self, forKey: .additionalSources)
        reprintedAs = try container.decodeIfPresent(Set<Reprint>.self, forKey: .reprintedAs)
        isReprinted = try container.decodeIfPresent(Bool.self, forKey: .isReprinted)
        inSrd = try container.decodeIfPresent(Reference.self, forKey: .inSrd)
        inSrd52 = try container.decodeIfPresent(Reference.self, forKey: .inSrd52)
        inBasicRules = try container.decodeIfPresent(Bool.self, forKey: .inBasicRules)
        inBasicRules2024 = try container.decodeIfPresent(Bool.self, forKey: .inBasicRules2024)
        isLegacy = try container.decodeIfPresent(Bool.self, forKey: .isLegacy)
        level = try container.decodeIfPresent(Int.self, forKey: .level)
        size = try container.decodeIfPresent(TagSet<Size>.self, forKey: .size)
        sizeNote = try container.decodeIfPresent(String.self, forKey: .sizeNote)
        type = try container.decodeIfPresent(CreatureType.self, forKey: .type)
        typeNote = try container.decodeIfPresent(String.self, forKey: .typeNote)
        alignment = try container.decodeIfPresent(Alignment.self, forKey: .alignment)
        alignmentPrefix = try container.decodeIfPresent(String.self, forKey: .alignmentPrefix)
        armorClass = try container.decodeIfPresent([ArmorClass].self, forKey: .armorClass)
        hitPoints = try container.decodeIfPresent(HitPoints.self, forKey: .hitPoints)
        speed = try container.decodeIfPresent(Speed.self, forKey: .speed)
        initiative = try container.decodeIfPresent(Initiative.self, forKey: .initiative)
        str = try container.decodeIfPresent(AbilityScore.self, forKey: .str)
        dex = try container.decodeIfPresent(AbilityScore.self, forKey: .dex)
        con = try container.decodeIfPresent(AbilityScore.self, forKey: .con)
        int = try container.decodeIfPresent(AbilityScore.self, forKey: .int)
        wis = try container.decodeIfPresent(AbilityScore.self, forKey: .wis)
        cha = try container.decodeIfPresent(AbilityScore.self, forKey: .cha)
        save = try container.decodeIfPresent(Save.self, forKey: .save)
        skill = try container.decodeIfPresent(SkillSet.self, forKey: .skill)
        tool = try container.decodeIfPresent(ToolSet.self, forKey: .tool)
        senses = try container.decodeIfPresent([String].self, forKey: .senses)
        passive = try container.decodeIfPresent(Passive.self, forKey: .passive)
        languages = try container.decodeIfPresent(Set<String>.self, forKey: .languages)
        proficiencyBonus = try container.decodeIfPresent(String.self, forKey: .proficiencyBonus)
        challengeRating = try container.decodeIfPresent(ChallengeRating.self, forKey: .challengeRating)
        damageVulnerability = try container.decodeIfPresent(Set<DamageVulnerability>.self, forKey: .damageVulnerability)
        damageResistance = try container.decodeIfPresent(Set<DamageResistance>.self, forKey: .damageResistance)
        damageImmunity = try container.decodeIfPresent(Set<DamageImmunity>.self, forKey: .damageImmunity)
        conditionImmunity = try container.decodeIfPresent(Set<ConditionImmunity>.self, forKey: .conditionImmunity)
        conditionInflict = try container.decodeIfPresent(Set<Condition>.self, forKey: .conditionInflict)
        conditionInflictLegendary = try container.decodeIfPresent(
            Set<Condition>.self,
            forKey: .conditionInflictLegendary,
        )
        conditionInflictSpell = try container.decodeIfPresent(Set<Condition>.self, forKey: .conditionInflictSpell)
        savingThrowForced = try container.decodeIfPresent(Set<SavingThrow>.self, forKey: .savingThrowForced)
        savingThrowForcedLegendary = try container.decodeIfPresent(
            Set<SavingThrow>.self,
            forKey: .savingThrowForcedLegendary,
        )
        savingThrowForcedSpell = try container.decodeIfPresent(Set<SavingThrow>.self, forKey: .savingThrowForcedSpell)
        damageDealt = try container.decodeIfPresent(TagSet<DamageType>.self, forKey: .damageDealt)
        damageDealtLegendary = try container.decodeIfPresent(TagSet<DamageType>.self, forKey: .damageDealtLegendary)
        damageDealtSpell = try container.decodeIfPresent(TagSet<DamageType>.self, forKey: .damageDealtSpell)
        environment = try container.decodeIfPresent(Set<EnvironmentType>.self, forKey: .environment)
        spellcasting = try container.decodeIfPresent([Spellcasting].self, forKey: .spellcasting)
        trait = try container.decodeIfPresent([Trait].self, forKey: .trait)
        actionNote = try container.decodeIfPresent(String.self, forKey: .actionNote)
        actionHeader = try container.decodeIfPresent([Entry].self, forKey: .actionHeader)
        action = try container.decodeIfPresent([Action].self, forKey: .action)
        bonusNote = try container.decodeIfPresent(String.self, forKey: .bonusNote)
        bonusHeader = try container.decodeIfPresent([Entry].self, forKey: .bonusHeader)
        bonus = try container.decodeIfPresent([Action].self, forKey: .bonus)
        reactionNote = try container.decodeIfPresent(String.self, forKey: .reactionNote)
        reactionHeader = try container.decodeIfPresent([Entry].self, forKey: .reactionHeader)
        reaction = try container.decodeIfPresent([Action].self, forKey: .reaction)
        legendaryGroup = try container.decodeIfPresent(LegendaryGroup.self, forKey: .legendaryGroup)
        legendaryActions = try container.decodeIfPresent(Int.self, forKey: .legendaryActions)
        legendaryActionsLair = try container.decodeIfPresent(Int.self, forKey: .legendaryActionsLair)
        legendaryActionsLairCondition = try container.decodeIfPresent(
            String.self,
            forKey: .legendaryActionsLairCondition,
        )
        legendaryHeader = try container.decodeIfPresent([Entry].self, forKey: .legendaryHeader)
        legendary = try container.decodeIfPresent([Action].self, forKey: .legendary)
        mythicHeader = try container.decodeIfPresent([Entry].self, forKey: .mythicHeader)
        mythic = try container.decodeIfPresent([Action].self, forKey: .mythic)
        footer = try container.decodeIfPresent([Entry].self, forKey: .footer)
        attachedItems = try container.decodeIfPresent(Set<String>.self, forKey: .attachedItems)
        gear = try container.decodeIfPresent([Gear].self, forKey: .gear)
        treasure = try container.decodeIfPresent(Set<Treasure>.self, forKey: .treasure)
        actionTags = try container.decodeIfPresent(Set<ActionTag>.self, forKey: .actionTags)
        languageTags = try container.decodeIfPresent(TagSet<LanguageTag>.self, forKey: .languageTags)
        miscTags = try container.decodeIfPresent(TagSet<MiscTag>.self, forKey: .miscTags)
        senseTags = try container.decodeIfPresent(TagSet<Sense>.self, forKey: .senseTags)
        spellcastingTags = try container.decodeIfPresent(TagSet<SpellcastingType>.self, forKey: .spellcastingTags)
        traitTags = try container.decodeIfPresent(Set<TraitTag>.self, forKey: .traitTags)
        dragonCastingColor = try container.decodeIfPresent(DragonColor.self, forKey: .dragonCastingColor)
        dragonAge = try container.decodeIfPresent(DragonAge.self, forKey: .dragonAge)
        summonedBySpell = try container.decodeIfPresent(String.self, forKey: .summonedBySpell)
        summonedBySpellLevel = try container.decodeIfPresent(Int.self, forKey: .summonedBySpellLevel)
        summonedByClass = try container.decodeIfPresent(String.self, forKey: .summonedByClass)
        summonedScaleByPlayerLevel = try container.decodeIfPresent(Bool.self, forKey: .summonedScaleByPlayerLevel)
        canBeFamiliar = try container.decodeIfPresent(Bool.self, forKey: .canBeFamiliar)
        isNamedCreature = try container.decodeIfPresent(Bool.self, forKey: .isNamedCreature)
        isNPC = try container.decodeIfPresent(Bool.self, forKey: .isNPC)
        hasToken = try container.decodeIfPresent(Bool.self, forKey: .hasToken)
        token = try container.decodeIfPresent(CreatureToken.self, forKey: .token)
        tokenCredit = try container.decodeIfPresent(String.self, forKey: .tokenCredit)
        isTokenCustom = try container.decodeIfPresent(Bool.self, forKey: .isTokenCustom)
        foundryTokenScale = try container.decodeIfPresent(Float.self, forKey: .foundryTokenScale)
        hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff)
        hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages)
        art = try container.decodeIfPresent([ArtItem].self, forKey: .art)
        soundClip = try container.decodeIfPresent(MediaHref.self, forKey: .soundClip)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(name, forKey: .name)
        try container.encodeIfPresent(shortName, forKey: .shortName)
        try container.encodeIfPresent(alias, forKey: .alias)
        try container.encodeIfPresent(group, forKey: .group)
        try container.encodeIfPresent(source, forKey: .source)
        try container.encodeIfPresent(sourceNote, forKey: .sourceNote)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(otherSources, forKey: .otherSources)
        try container.encodeIfPresent(referenceSources, forKey: .referenceSources)
        try container.encodeIfPresent(additionalSources, forKey: .additionalSources)
        try container.encodeIfPresent(reprintedAs, forKey: .reprintedAs)
        try container.encodeIfPresent(isReprinted, forKey: .isReprinted)
        try container.encodeIfPresent(inSrd, forKey: .inSrd)
        try container.encodeIfPresent(inSrd52, forKey: .inSrd52)
        try container.encodeIfPresent(inBasicRules, forKey: .inBasicRules)
        try container.encodeIfPresent(inBasicRules2024, forKey: .inBasicRules2024)
        try container.encodeIfPresent(isLegacy, forKey: .isLegacy)
        try container.encodeIfPresent(level, forKey: .level)
        try container.encodeIfPresent(size, forKey: .size)
        try container.encodeIfPresent(sizeNote, forKey: .sizeNote)
        try container.encodeIfPresent(type, forKey: .type)
        try container.encodeIfPresent(typeNote, forKey: .typeNote)
        try container.encodeIfPresent(alignment, forKey: .alignment)
        try container.encodeIfPresent(alignmentPrefix, forKey: .alignmentPrefix)
        try container.encodeIfPresent(armorClass, forKey: .armorClass)
        try container.encodeIfPresent(hitPoints, forKey: .hitPoints)
        try container.encodeIfPresent(speed, forKey: .speed)
        try container.encodeIfPresent(initiative, forKey: .initiative)
        try container.encodeIfPresent(str, forKey: .str)
        try container.encodeIfPresent(dex, forKey: .dex)
        try container.encodeIfPresent(con, forKey: .con)
        try container.encodeIfPresent(int, forKey: .int)
        try container.encodeIfPresent(wis, forKey: .wis)
        try container.encodeIfPresent(cha, forKey: .cha)
        try container.encodeIfPresent(save, forKey: .save)
        try container.encodeIfPresent(skill, forKey: .skill)
        try container.encodeIfPresent(tool, forKey: .tool)
        try container.encodeIfPresent(senses, forKey: .senses)
        try container.encodeIfPresent(passive, forKey: .passive)
        try container.encodeIfPresent(languages, forKey: .languages)
        try container.encodeIfPresent(proficiencyBonus, forKey: .proficiencyBonus)
        try container.encodeIfPresent(challengeRating, forKey: .challengeRating)
        try container.encodeIfPresent(damageVulnerability, forKey: .damageVulnerability)
        try container.encodeIfPresent(damageResistance, forKey: .damageResistance)
        try container.encodeIfPresent(damageImmunity, forKey: .damageImmunity)
        try container.encodeIfPresent(conditionImmunity, forKey: .conditionImmunity)
        try container.encodeIfPresent(conditionInflict, forKey: .conditionInflict)
        try container.encodeIfPresent(conditionInflictLegendary, forKey: .conditionInflictLegendary)
        try container.encodeIfPresent(conditionInflictSpell, forKey: .conditionInflictSpell)
        try container.encodeIfPresent(savingThrowForced, forKey: .savingThrowForced)
        try container.encodeIfPresent(savingThrowForcedLegendary, forKey: .savingThrowForcedLegendary)
        try container.encodeIfPresent(savingThrowForcedSpell, forKey: .savingThrowForcedSpell)
        try container.encodeIfPresent(damageDealt, forKey: .damageDealt)
        try container.encodeIfPresent(damageDealtLegendary, forKey: .damageDealtLegendary)
        try container.encodeIfPresent(damageDealtSpell, forKey: .damageDealtSpell)
        try container.encodeIfPresent(environment, forKey: .environment)
        try container.encodeIfPresent(spellcasting, forKey: .spellcasting)
        try container.encodeIfPresent(trait, forKey: .trait)
        try container.encodeIfPresent(actionNote, forKey: .actionNote)
        try container.encodeIfPresent(actionHeader, forKey: .actionHeader)
        try container.encodeIfPresent(action, forKey: .action)
        try container.encodeIfPresent(bonusNote, forKey: .bonusNote)
        try container.encodeIfPresent(bonusHeader, forKey: .bonusHeader)
        try container.encodeIfPresent(bonus, forKey: .bonus)
        try container.encodeIfPresent(reactionNote, forKey: .reactionNote)
        try container.encodeIfPresent(reactionHeader, forKey: .reactionHeader)
        try container.encodeIfPresent(reaction, forKey: .reaction)
        try container.encodeIfPresent(legendaryGroup, forKey: .legendaryGroup)
        try container.encodeIfPresent(legendaryActions, forKey: .legendaryActions)
        try container.encodeIfPresent(legendaryActionsLair, forKey: .legendaryActionsLair)
        try container.encodeIfPresent(legendaryActionsLairCondition, forKey: .legendaryActionsLairCondition)
        try container.encodeIfPresent(legendaryHeader, forKey: .legendaryHeader)
        try container.encodeIfPresent(legendary, forKey: .legendary)
        try container.encodeIfPresent(mythicHeader, forKey: .mythicHeader)
        try container.encodeIfPresent(mythic, forKey: .mythic)
        try container.encodeIfPresent(footer, forKey: .footer)
        try container.encodeIfPresent(attachedItems, forKey: .attachedItems)
        try container.encodeIfPresent(gear, forKey: .gear)
        try container.encodeIfPresent(treasure, forKey: .treasure)
        try container.encodeIfPresent(actionTags, forKey: .actionTags)
        try container.encodeIfPresent(languageTags, forKey: .languageTags)
        try container.encodeIfPresent(miscTags, forKey: .miscTags)
        try container.encodeIfPresent(senseTags, forKey: .senseTags)
        try container.encodeIfPresent(spellcastingTags, forKey: .spellcastingTags)
        try container.encodeIfPresent(traitTags, forKey: .traitTags)
        try container.encodeIfPresent(dragonCastingColor, forKey: .dragonCastingColor)
        try container.encodeIfPresent(dragonAge, forKey: .dragonAge)
        try container.encodeIfPresent(summonedBySpell, forKey: .summonedBySpell)
        try container.encodeIfPresent(summonedBySpellLevel, forKey: .summonedBySpellLevel)
        try container.encodeIfPresent(summonedByClass, forKey: .summonedByClass)
        try container.encodeIfPresent(summonedScaleByPlayerLevel, forKey: .summonedScaleByPlayerLevel)
        try container.encodeIfPresent(canBeFamiliar, forKey: .canBeFamiliar)
        try container.encodeIfPresent(isNamedCreature, forKey: .isNamedCreature)
        try container.encodeIfPresent(isNPC, forKey: .isNPC)
        try container.encodeIfPresent(hasToken, forKey: .hasToken)
        try container.encodeIfPresent(token, forKey: .token)
        try container.encodeIfPresent(tokenCredit, forKey: .tokenCredit)
        try container.encodeIfPresent(isTokenCustom, forKey: .isTokenCustom)
        try container.encodeIfPresent(foundryTokenScale, forKey: .foundryTokenScale)
        try container.encodeIfPresent(hasFluff, forKey: .hasFluff)
        try container.encodeIfPresent(hasFluffImages, forKey: .hasFluffImages)
        try container.encodeIfPresent(art, forKey: .art)
        try container.encodeIfPresent(soundClip, forKey: .soundClip)
    }
}

extension Creature.AbilityScore: Codable {
    enum SpecialCodingKeys: String, CodingKey {
        case special
    }

    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(Int.self) {
            self = .score(value)
        } else {
            let container = try decoder.container(keyedBy: SpecialCodingKeys.self)
            self = try .special(container.decode(String.self, forKey: .special))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .score(score):
            var container = encoder.singleValueContainer()
            try container.encode(score)
        case let .special(special):
            var container = encoder.container(keyedBy: SpecialCodingKeys.self)
            try container.encode(special, forKey: .special)
        }
    }
}

extension Creature.Alignment: Codable {
    enum SpecialCodingKeys: String, CodingKey {
        case special
    }

    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(Alignment.self) {
            self = .alignment(value)
        } else if let value = try? decoder.singleValueContainer().decode([Choice].self) {
            self = .choice(value)
        } else {
            var array = try decoder.unkeyedContainer()
            let container = try array.nestedContainer(keyedBy: SpecialCodingKeys.self)
            self = try .special(container.decode(String.self, forKey: .special))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .alignment(options):
            var container = encoder.singleValueContainer()
            try container.encode(options)
        case let .choice(choices):
            var container = encoder.singleValueContainer()
            try container.encode(choices)
        case let .special(special):
            var array = encoder.unkeyedContainer()
            var container = array.nestedContainer(keyedBy: SpecialCodingKeys.self)
            try container.encode(special, forKey: .special)
        }
    }
}

extension Creature.ArmorClass: Codable {
    enum ObtainedCodingKeys: String, CodingKey {
        case ac
        case from
        case condition
        case braces
    }

    enum SpecialCodingKeys: String, CodingKey {
        case special
    }

    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(Int.self) {
            self = .ac(value)
        } else if let values = try? decoder.container(keyedBy: SpecialCodingKeys.self),
                  let value = try? values.decode(String.self, forKey: .special)
        {
            self = .special(value)
        } else {
            let container = try decoder.container(keyedBy: ObtainedCodingKeys.self)
            self = try .obtained(
                container.decode(Int.self, forKey: .ac),
                from: container.decodeIfPresent([String].self, forKey: .from),
                condition: container.decodeIfPresent(String.self, forKey: .condition),
                braces: container.decodeIfPresent(Bool.self, forKey: .braces),
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .ac(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .special(value):
            var container = encoder.container(keyedBy: SpecialCodingKeys.self)
            try container.encode(value, forKey: .special)
        case let .obtained(ac, from, condition, braces):
            var container = encoder.container(keyedBy: ObtainedCodingKeys.self)
            try container.encode(ac, forKey: .ac)
            try container.encodeIfPresent(from, forKey: .from)
            try container.encodeIfPresent(condition, forKey: .condition)
            try container.encodeIfPresent(braces, forKey: .braces)
        }
    }
}

extension Creature.ChallengeRating: Codable {
    enum CodingKeys: String, CodingKey {
        case cr
        case lair
        case coven
        case xp
        case xpLair
        case xpMythic
    }

    public init(from decoder: any Decoder) throws {
        if let container = try? decoder.singleValueContainer(),
           let value = try? container.decode(String.self)
        {
            cr = value
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            cr = try container.decode(String.self, forKey: .cr)
            lair = try? container.decodeIfPresent(String.self, forKey: .lair)
            coven = try? container.decodeIfPresent(String.self, forKey: .coven)
            xp = try container.decodeIfPresent(Int.self, forKey: .xp)
            xpLair = try? container.decodeIfPresent(Int.self, forKey: .xpLair)
            xpMythic = try container.decodeIfPresent(Int.self, forKey: .xpMythic)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if lair == nil, coven == nil, xp == nil, xpLair == nil, xpMythic == nil {
            var container = encoder.singleValueContainer()
            try container.encode(cr)
        } else {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(cr, forKey: .cr)
            try container.encodeIfPresent(lair, forKey: .lair)
            try container.encodeIfPresent(coven, forKey: .coven)
            try container.encodeIfPresent(xp, forKey: .xp)
            try container.encodeIfPresent(xpLair, forKey: .xpLair)
            try container.encodeIfPresent(xpMythic, forKey: .xpMythic)
        }
    }
}

extension Creature.ConditionImmunity: Codable {
    enum CodingKeys: String, CodingKey {
        case conditions = "conditionImmune"
        case preNote
        case note
        case conditional = "cond"
    }

    enum SpecialCodingKeys: String, CodingKey {
        case special
    }

    public init(from decoder: any Decoder) throws {
        if let container = try? decoder.singleValueContainer(),
           let value = try? container.decode(Condition.self)
        {
            self = .condition(value)
        } else if let container = try? decoder.container(keyedBy: SpecialCodingKeys.self),
                  let value = try? container.decode(String.self, forKey: .special)
        {
            self = .special(value)
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self = try .conditional(
                container.decode(Set<Creature.ConditionImmunity>.self, forKey: .conditions),
                preNote: container.decodeIfPresent(String.self, forKey: .preNote),
                note: container.decodeIfPresent(String.self, forKey: .note),
                conditional: container.decodeIfPresent(Bool.self, forKey: .conditional),
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .condition(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .special(value):
            var container = encoder.container(keyedBy: SpecialCodingKeys.self)
            try container.encode(value, forKey: .special)
        case let .conditional(conditions, preNote, note, cond):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(conditions, forKey: .conditions)
            try container.encodeIfPresent(preNote, forKey: .preNote)
            try container.encodeIfPresent(note, forKey: .note)
            try container.encodeIfPresent(cond, forKey: .conditional)
        }
    }
}

extension Creature.CreatureType.Choice: Codable {
    enum ChoiceCodingKeys: String, CodingKey {
        case choose
    }

    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(CreatureType.self) {
            self = .type(value)
        } else {
            let values = try decoder.container(keyedBy: ChoiceCodingKeys.self)
            self = try .choice(values.decode(Set<CreatureType>.self, forKey: .choose))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .type(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .choice(value):
            var values = encoder.container(keyedBy: ChoiceCodingKeys.self)
            try values.encode(value, forKey: .choose)
        }
    }
}

extension Creature.CreatureType: Codable {
    enum CodingKeys: String, CodingKey {
        case type
        case typeHidden
        case swarmSize
        case tags
        case sidekickType
        case sidekickTags
        case sidekickHidden
        case note
    }

    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(CreatureType.self) {
            type = .type(value)
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            type = try container.decode(Choice.self, forKey: .type)
            typeHidden = try container.decodeIfPresent(Bool.self, forKey: .typeHidden)
            swarmSize = try container.decodeIfPresent(Tagged<Size>.self, forKey: .swarmSize)?.value
            tags = try container.decodeIfPresent(Set<Tag>.self, forKey: .tags)
            sidekickType = try container.decodeIfPresent(SidekickType.self, forKey: .sidekickType)
            sidekickTags = try container.decodeIfPresent(Set<Tag>.self, forKey: .sidekickTags)
            sidekickHidden = try container.decodeIfPresent(Bool.self, forKey: .sidekickHidden)
            note = try container.decodeIfPresent(String.self, forKey: .note)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if case let .type(value) = type,
           typeHidden == nil,
           swarmSize == nil,
           tags == nil,
           sidekickType == nil,
           sidekickTags == nil,
           sidekickHidden == nil,
           note == nil
        {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        } else {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(type, forKey: .type)
            try container.encodeIfPresent(typeHidden, forKey: .typeHidden)
            try container.encodeIfPresent(Tagged(swarmSize), forKey: .swarmSize)
            try container.encodeIfPresent(tags, forKey: .tags)
            try container.encodeIfPresent(sidekickType, forKey: .sidekickType)
            try container.encodeIfPresent(sidekickTags, forKey: .sidekickTags)
            try container.encodeIfPresent(sidekickHidden, forKey: .sidekickHidden)
            try container.encodeIfPresent(note, forKey: .note)
        }
    }
}

extension Creature.DamageImmunity: Codable {
    enum CodingKeys: String, CodingKey {
        case damageTypes = "immune"
        case preNote
        case note
        case conditional = "cond"
    }

    enum SpecialCodingKeys: String, CodingKey {
        case special
    }

    public init(from decoder: any Decoder) throws {
        if let container = try? decoder.singleValueContainer(),
           let value = try? container.decode(DamageType.self)
        {
            self = .damage(value)
        } else if let container = try? decoder.container(keyedBy: SpecialCodingKeys.self),
                  let value = try? container.decode(String.self, forKey: .special)
        {
            self = .special(value)
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self = try .conditional(
                container.decode(Set<Creature.DamageImmunity>.self, forKey: .damageTypes),
                preNote: container.decodeIfPresent(String.self, forKey: .preNote),
                note: container.decodeIfPresent(String.self, forKey: .note),
                conditional: container.decodeIfPresent(Bool.self, forKey: .conditional),
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .damage(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .special(value):
            var container = encoder.container(keyedBy: SpecialCodingKeys.self)
            try container.encode(value, forKey: .special)
        case let .conditional(damageTypes, preNote, note, cond):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(damageTypes, forKey: .damageTypes)
            try container.encodeIfPresent(preNote, forKey: .preNote)
            try container.encodeIfPresent(note, forKey: .note)
            try container.encodeIfPresent(cond, forKey: .conditional)
        }
    }
}

extension Creature.DamageResistance: Codable {
    enum CodingKeys: String, CodingKey {
        case damageTypes = "resist"
        case preNote
        case note
        case conditional = "cond"
    }

    enum SpecialCodingKeys: String, CodingKey {
        case special
    }

    public init(from decoder: any Decoder) throws {
        if let container = try? decoder.singleValueContainer(),
           let value = try? container.decode(DamageType.self)
        {
            self = .damage(value)
        } else if let container = try? decoder.container(keyedBy: SpecialCodingKeys.self),
                  let value = try? container.decode(String.self, forKey: .special)
        {
            self = .special(value)
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self = try .conditional(
                container.decode(Set<Creature.DamageResistance>.self, forKey: .damageTypes),
                preNote: container.decodeIfPresent(String.self, forKey: .preNote),
                note: container.decodeIfPresent(String.self, forKey: .note),
                conditional: container.decodeIfPresent(Bool.self, forKey: .conditional),
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .damage(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .special(value):
            var container = encoder.container(keyedBy: SpecialCodingKeys.self)
            try container.encode(value, forKey: .special)
        case let .conditional(damageTypes, preNote, note, cond):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(damageTypes, forKey: .damageTypes)
            try container.encodeIfPresent(preNote, forKey: .preNote)
            try container.encodeIfPresent(note, forKey: .note)
            try container.encodeIfPresent(cond, forKey: .conditional)
        }
    }
}

extension Creature.DamageVulnerability: Codable {
    enum CodingKeys: String, CodingKey {
        case damageTypes = "vulnerable"
        case preNote
        case note
        case conditional = "cond"
    }

    enum SpecialCodingKeys: String, CodingKey {
        case special
    }

    public init(from decoder: any Decoder) throws {
        if let container = try? decoder.singleValueContainer(),
           let value = try? container.decode(DamageType.self)
        {
            self = .damage(value)
        } else if let container = try? decoder.container(keyedBy: SpecialCodingKeys.self),
                  let value = try? container.decode(String.self, forKey: .special)
        {
            self = .special(value)
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self = try .conditional(
                container.decode(Set<Creature.DamageVulnerability>.self, forKey: .damageTypes),
                preNote: container.decodeIfPresent(String.self, forKey: .preNote),
                note: container.decodeIfPresent(String.self, forKey: .note),
                conditional: container.decodeIfPresent(Bool.self, forKey: .conditional),
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .damage(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .special(value):
            var container = encoder.container(keyedBy: SpecialCodingKeys.self)
            try container.encode(value, forKey: .special)
        case let .conditional(damageTypes, preNote, note, cond):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(damageTypes, forKey: .damageTypes)
            try container.encodeIfPresent(preNote, forKey: .preNote)
            try container.encodeIfPresent(note, forKey: .note)
            try container.encodeIfPresent(cond, forKey: .conditional)
        }
    }
}

extension Creature.Gear: Codable {
    enum CodingKeys: String, CodingKey {
        case item
        case quantity
        case displayName
    }

    public init(from decoder: any Decoder) throws {
        if let container = try? decoder.singleValueContainer(),
           let value = try? container.decode(String.self)
        {
            item = value
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            item = try container.decode(String.self, forKey: .item)
            quantity = try container.decodeIfPresent(Int.self, forKey: .quantity)
            displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if quantity == nil, displayName == nil {
            var container = encoder.singleValueContainer()
            try container.encode(item)
        } else {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(item, forKey: .item)
            try container.encodeIfPresent(quantity, forKey: .quantity)
            try container.encodeIfPresent(displayName, forKey: .displayName)
        }
    }
}

extension Creature.HitPoints: Codable {
    enum CodingKeys: String, CodingKey {
        case average
        case formula
        case isTemporary
    }

    enum SpecialCodingKeys: String, CodingKey {
        case special
        case isTemporary
    }

    public init(from decoder: any Decoder) throws {
        if let container = try? decoder.container(keyedBy: SpecialCodingKeys.self),
           let value = try? container.decode(String.self, forKey: .special)
        {
            let isTemporary = try container.decodeIfPresent(Bool.self, forKey: .isTemporary) ?? false
            self = .special(value, isTemporary: isTemporary)
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let formula = try container.decode(String.self, forKey: .formula)
            let average = try container.decode(Int.self, forKey: .average)
            let isTemporary = try container.decodeIfPresent(Bool.self, forKey: .isTemporary) ?? false

            if let notation = DiceNotation(string: formula) {
                if average == notation.average {
                    self = .hp(notation, isTemporary: isTemporary)
                } else {
                    self = .hp(notation, givenAverage: average, isTemporary: isTemporary)
                }
            } else {
                self = .unrollable(formula: formula, average: average, isTemporary: isTemporary)
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .hp(notation, givenAverage, isTemporary):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("\(notation)", forKey: .formula)
            try container.encode(givenAverage ?? notation.average, forKey: .average)
            try container.encodeIfPresent(isTemporary ? true : nil, forKey: .isTemporary)
        case let .unrollable(formula, average, isTemporary):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(formula, forKey: .formula)
            try container.encode(average, forKey: .average)
            try container.encodeIfPresent(isTemporary ? true : nil, forKey: .isTemporary)
        case let .special(special, isTemporary):
            var container = encoder.container(keyedBy: SpecialCodingKeys.self)
            try container.encode(special, forKey: .special)
            try container.encodeIfPresent(isTemporary ? true : nil, forKey: .isTemporary)
        }
    }
}

extension Creature.Initiative.Advantage: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let value = try container.decode(String.self)

        switch value {
        case "adv": self = .advantage
        case "dis": self = .disadvantage
        default:
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unknown value: \(value)",
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .advantage: try container.encode("adv")
        case .disadvantage: try container.encode("dis")
        }
    }
}

extension Creature.Initiative: Codable {
    enum CodingKeys: String, CodingKey {
        case initiative
        case proficiency
        case advantage = "advantageMode"
    }

    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(Int.self) {
            initiative = value
        } else {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            initiative = try container.decodeIfPresent(Int.self, forKey: .initiative)
            proficiency = try container.decodeIfPresent(Proficiency.self, forKey: .proficiency)
            advantage = try container.decodeIfPresent(Advantage.self, forKey: .advantage)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        if let initiative, proficiency == nil, advantage == nil {
            var container = encoder.singleValueContainer()
            try container.encode(initiative)
        } else {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encodeIfPresent(initiative, forKey: .initiative)
            try container.encodeIfPresent(proficiency, forKey: .proficiency)
            try container.encodeIfPresent(advantage, forKey: .advantage)
        }
    }
}

extension Creature.Passive: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(String.self) {
            self = .special(value)
        } else {
            self = try .score(container.decode(Int.self))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case let .score(score):
            try container.encode(score)
        case let .special(special):
            try container.encode(special)
        }
    }
}

extension Creature.ShortName: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(Bool.self), value {
            self = .useName
        } else {
            self = try .name(container.decode(String.self))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case let .name(value): try container.encode(value)
        case .useName: try container.encode(true)
        }
    }
}

extension Creature.SkillSet: Codable {
    typealias CodingKeys = EnumCodingKey<Skill>

    enum OtherCodingKeys: String, CodingKey {
        case oneOf
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        for key in container.allKeys {
            if key.stringValue == "other" || key.stringValue == "special" {
                continue
            }

            guard let value = key.value else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: container,
                    debugDescription: "Unknown skill: \(key)",
                )
            }
            skills[value] = try container.decodeIfPresent(String.self, forKey: key)
        }

        if var array = try? container.nestedUnkeyedContainer(forKey: CodingKeys(stringValue: "other")) {
            other = []
            while let nested = try? array.nestedContainer(keyedBy: OtherCodingKeys.self) {
                // If we try and decode [Skill: String] here, it looks for Array<Any>.
                let oneOf = try nested.nestedContainer(keyedBy: CodingKeys.self, forKey: .oneOf)
                try other?.append(
                    CodingKeys.allCases
                        .reduce(into: [Skill: String]()) { result, key in
                            result[key.value!] = try oneOf.decodeIfPresent(String.self, forKey: key)
                        },
                )
            }
        }

        special = try container.decodeIfPresent(String.self, forKey: CodingKeys(stringValue: "special"))
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        for key in CodingKeys.allCases {
            try container.encodeIfPresent(skills[key.value!], forKey: key)
        }

        if let other {
            var array = container.nestedUnkeyedContainer(forKey: CodingKeys(stringValue: "other"))
            for choice in other {
                var nested = array.nestedContainer(keyedBy: OtherCodingKeys.self)
                // If we encode choice here, it encodes it as an Array.
                var oneOf = nested.nestedContainer(keyedBy: CodingKeys.self, forKey: .oneOf)
                for key in CodingKeys.allCases {
                    try oneOf.encodeIfPresent(choice[key.value!], forKey: key)
                }
            }
        }

        try container.encodeIfPresent(special, forKey: CodingKeys(stringValue: "special"))
    }
}

extension Creature.ToolSet: Codable {
    typealias CodingKeys = EnumCodingKey<Tool>

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        for key in container.allKeys {
            guard let value = key.value else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: container,
                    debugDescription: "Unknown tool: \(key)",
                )
            }
            tools[value] = try container.decodeIfPresent(String.self, forKey: key)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        for key in CodingKeys.allCases {
            try container.encodeIfPresent(tools[key.value!], forKey: key)
        }
    }
}
