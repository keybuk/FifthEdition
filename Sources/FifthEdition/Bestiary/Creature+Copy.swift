//
//  Creature+Copy.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Creature: CopyResolvable {
    /// Decodes a copy of other content.
    /// - Parameters:
    ///   - decoder: Decoder for the content.
    ///   - parent: Content that the copy starts from.
    ///   - templates: Templates by identity, which include every one that the copy applies.
    /// - Throws: `DecodingError` when the data is not valid, or a change can't be made.
    init(from decoder: any Decoder, copying parent: Creature, templates: [UID: CreatureTemplate]) throws {
        try self.init(from: decoder, configuration: DecodingConfiguration(parent: parent, templates: templates))
    }
}

public extension Creature {
    /// Returns a copy of the creature, as new content of its own, with templates applied.
    ///
    /// The copy has every property of the creature, except the properties of ``PreservableProperty`` that `preserve`
    /// doesn't hold, which describe the printing of the creature rather than its stat block. Its ``copyOf`` is the
    /// creature's ``uid``. Each template then sets its ``CreatureTemplate/replacements``, and makes its
    /// ``CreatureTemplate/changes``, in order. Prerequisites aren't checked; ``meets(_:)`` does that.
    ///
    /// ```swift
    /// let archer = try goblin.copy(name: "Goblin Archer", source: "HB")
    /// archer.armorClass  // goblin.armorClass
    /// archer.page        // nil
    /// archer.copyOf      // "Goblin|MM"
    ///
    /// let zombie = try ogre.copy(name: "Ogre Zombie", source: "HB", applying: [zombieTemplate])
    /// ```
    ///
    /// - Parameters:
    ///   - name: Name of the copy.
    ///   - source: Source the copy comes from.
    ///   - preserve: Properties of ``PreservableProperty`` the copy takes from the creature.
    ///   - templates: Templates to apply to the copy, in order.
    /// - Returns: The copy.
    /// - Throws: ``CopyError`` when a template makes a change that the creature can't take.
    func copy(
        name: String,
        source: String,
        preserving preserve: Set<PreservableProperty> = [],
        applying templates: [CreatureTemplate] = [],
    ) throws(CopyError) -> Creature {
        var copy = copy(name: name, source: source, preserving: preserve, replacing: templates)
        try copy.apply(templates.reduce(into: Change()) { $0 += $1.changes })
        return copy
    }
}

extension Creature {
    /// Returns a copy of the creature with the replacements of templates set, but not their changes.
    ///
    /// Decoding a ``Copy`` makes this copy, takes the properties the copy leaves out from it, then makes the copy's
    /// changes before those of the templates.
    ///
    /// - Parameters:
    ///   - name: Name of the copy.
    ///   - source: Source the copy comes from.
    ///   - preserve: Properties of ``PreservableProperty`` the copy takes from the creature.
    ///   - templates: Templates whose replacements to set, in order.
    /// - Returns: The copy.
    func copy(
        name: String,
        source: String,
        preserving preserve: Set<PreservableProperty>,
        replacing templates: [CreatureTemplate],
    ) -> Creature {
        var copy = self
        copy.name = name
        copy.source = source
        copy.copyOf = uid
        if source != self.source {
            copy._edition = nil
        }

        for property in PreservableProperty.allCases where !preserve.contains(property) {
            switch property {
            case .page: copy.page = nil
            case .srd: copy.srd = nil
            case .srd52: copy.srd52 = nil
            case .basicRules: copy.basicRules = nil
            case .basicRules2024: copy.basicRules2024 = nil
            case .otherSources: copy.otherSources = []
            case .referenceSources: copy.referenceSources = []
            case .reprintedAs: copy.reprintedAs = []
            case .versions: copy.versions = []
            case .variants: copy.variants = []
            case .legendaryGroup: copy.legendaryGroup = nil
            case .habitat: copy.habitat = []
            case .canBeFamiliar: copy.canBeFamiliar = false
            case .dragonColor: copy.dragonColor = nil
            case .hasToken: copy.hasToken = false
            case .tokenCredit: copy.tokenCredit = nil
            case .isTokenCustom: copy.isTokenCustom = false
            case .foundryTokenScale: copy.foundryTokenScale = nil
            case .art: copy.art = []
            case .soundClip: copy.soundClip = nil
            case .hasFluff: copy.hasFluff = false
            case .hasFluffImages: copy.hasFluffImages = false
            }
        }

        // Each template sets the values it replaces, keeping the notes that go with them.
        for replacements in templates.map(\.replacements) {
            if let size = replacements.size {
                copy.size.sizes = size
            }
            if let type = replacements.type {
                let typeNote = copy.type.typeNote
                copy.type = type
                copy.type.typeNote = typeNote
            }
            if let speeds = replacements.speeds {
                copy.speeds = speeds
            }
            if let intelligence = replacements.intelligence {
                copy.abilities[.intelligence] = intelligence
            }
            if let legendaryGroup = replacements.legendaryGroup {
                copy.legendaryGroup = legendaryGroup
            }
        }
        return copy
    }
}

extension Creature {
    /// Takes the value of a key that a copy leaves out from the creature it copies.
    ///
    /// Properties that hold several keys take only the part that `key` holds, so that a copy can state one and
    /// inherit the others: `type` and `typeNote`, `level` and the sidekick parts of `type`, `size` and `sizeNote`,
    /// `alignment` and `alignmentPrefix`, `cr` and `pbNote`, and each ability.
    ///
    /// - Parameters:
    ///   - key: Key that the copy leaves out.
    ///   - base: Copy of the parent, from ``copy(name:source:preserving:replacing:)``.
    mutating func inherit(_ key: CodingKeys, from base: Creature) {
        switch key {
        // Identity is always stated by the copy.
        case .name, .source, .copy, .copyOf, .versionUIDs, .versionOf, .edition:
            break
        case .shortNameForm: shortNameForm = base.shortNameForm
        case .alias: alias = base.alias
        case .group: group = base.group
        case .level:
            // Keep the sidekick parts of the type that the copy states.
            if sidekick != nil {
                sidekick?.level = base.sidekick?.level
            } else if let level = base.sidekick?.level {
                sidekick = Sidekick(level: level)
            }
        case .size: size.sizes = base.size.sizes
        case .sizeNote: size.note = base.size.note
        case .type:
            // Keep the type note and sidekick level that the copy states.
            let typeNote = type.typeNote
            type = base.type
            type.typeNote = typeNote
            let level = sidekick?.level
            sidekick = base.sidekick
            sidekick?.level = level
            if sidekick == nil, let level {
                sidekick = Sidekick(level: level)
            }
        case .typeNote: type.typeNote = base.type.typeNote
        case .sourceHover: sourceHover = base.sourceHover
        case .otherSources: otherSources = base.otherSources
        case .referenceSources: referenceSources = base.referenceSources
        case .reprintedAs: reprintedAs = base.reprintedAs
        case .hasReprint: hasReprint = base.hasReprint
        case .alignment:
            // Keep the prefix that the copy states.
            let prefix = alignment.prefix
            alignment = base.alignment
            alignment.prefix = prefix
        case .alignmentPrefix: alignment.prefix = base.alignment.prefix
        case .armorClass: armorClass = base.armorClass
        case .hitPoints: hitPoints = base.hitPoints
        case .speeds: speeds = base.speeds
        case .initiative: initiative = base.initiative
        case .str: abilities[.strength] = base.abilities[.strength]
        case .dex: abilities[.dexterity] = base.abilities[.dexterity]
        case .con: abilities[.constitution] = base.abilities[.constitution]
        case .int: abilities[.intelligence] = base.abilities[.intelligence]
        case .wis: abilities[.wisdom] = base.abilities[.wisdom]
        case .cha: abilities[.charisma] = base.abilities[.charisma]
        case .savingThrows: savingThrows = base.savingThrows
        case .skills: skills = base.skills
        case .tools: tools = base.tools
        case .gear: gear = base.gear
        case .senses: senses = base.senses
        case .passivePerception: passivePerception = base.passivePerception
        case .languages: languages = base.languages
        case .proficiencyBonus:
            // Keep the rest of the challenge that the copy states.
            if challenge != nil {
                challenge?.proficiencyBonus = base.challenge?.proficiencyBonus
            } else if let proficiencyBonus = base.challenge?.proficiencyBonus {
                challenge = Challenge(proficiencyBonus: proficiencyBonus)
            }
        case .challenge:
            // Keep the proficiency bonus that the copy states.
            let proficiencyBonus = challenge?.proficiencyBonus
            challenge = base.challenge
            challenge?.proficiencyBonus = proficiencyBonus
            if challenge == nil, let proficiencyBonus {
                challenge = Challenge(proficiencyBonus: proficiencyBonus)
            }
        case .damageVulnerabilities: damageVulnerabilities = base.damageVulnerabilities
        case .damageResistances: damageResistances = base.damageResistances
        case .damageImmunities: damageImmunities = base.damageImmunities
        case .conditionImmunities: conditionImmunities = base.conditionImmunities
        case .spellcasting: spellcasting = base.spellcasting
        case .trait: trait = base.trait
        case .actionNote: actionNote = base.actionNote
        case .actionHeader: actionHeader = base.actionHeader
        case .action: action = base.action
        case .bonusNote: bonusNote = base.bonusNote
        case .bonusHeader: bonusHeader = base.bonusHeader
        case .bonus: bonus = base.bonus
        case .reactionNote: reactionNote = base.reactionNote
        case .reactionHeader: reactionHeader = base.reactionHeader
        case .reaction: reaction = base.reaction
        case .legendaryGroup: legendaryGroup = base.legendaryGroup
        case .legendaryActions: legendaryActions = base.legendaryActions
        case .legendaryActionsLair: legendaryActionsLair = base.legendaryActionsLair
        case .legendaryActionsLairCondition: legendaryActionsLairCondition = base.legendaryActionsLairCondition
        case .legendaryHeader: legendaryHeader = base.legendaryHeader
        case .legendary: legendary = base.legendary
        case .mythicHeader: mythicHeader = base.mythicHeader
        case .mythic: mythic = base.mythic
        case .variants: variants = base.variants
        case .page: page = base.page
        case .canBeFamiliar: canBeFamiliar = base.canBeFamiliar
        case .additionalSources: additionalSources = base.additionalSources
        case .hasToken: hasToken = base.hasToken
        case .tokenCredit: tokenCredit = base.tokenCredit
        case .isTokenCustom: isTokenCustom = base.isTokenCustom
        case .foundryTokenScale: foundryTokenScale = base.foundryTokenScale
        case .art: art = base.art
        case .externalSources: externalSources = base.externalSources
        case .resources: resources = base.resources
        case .token: token = base.token
        // Keep the image of a copy that states its URL.
        case .tokenUrl, .tokenHref: tokenHref = tokenHref ?? base.tokenHref
        case .tokenHref3D: tokenHref3D = base.tokenHref3D
        case .isNamedCreature: isNamedCreature = base.isNamedCreature
        case .isNPC: isNPC = base.isNPC
        case .habitat: habitat = base.habitat
        case .treasure: treasure = base.treasure
        case .soundClip: soundClip = base.soundClip
        case .dragonColor: dragonColor = base.dragonColor
        case .dragonAge: dragonAge = base.dragonAge
        case .traitTags: traitTags = base.traitTags
        case .actionTags: actionTags = base.actionTags
        case .languageTags: languageTags = base.languageTags
        case .senseTags: senseTags = base.senseTags
        case .spellcastingTags: spellcastingTags = base.spellcastingTags
        case .damageDealt: damageDealt = base.damageDealt
        case .damageDealtSpell: damageDealtSpell = base.damageDealtSpell
        case .damageDealtLegendary: damageDealtLegendary = base.damageDealtLegendary
        case .miscTags: miscTags = base.miscTags
        case .equipment: equipment = base.equipment
        case .conditionInflict: conditionInflict = base.conditionInflict
        case .conditionInflictLegendary: conditionInflictLegendary = base.conditionInflictLegendary
        case .conditionInflictSpell: conditionInflictSpell = base.conditionInflictSpell
        case .savingThrowForced: savingThrowForced = base.savingThrowForced
        case .savingThrowForcedLegendary: savingThrowForcedLegendary = base.savingThrowForcedLegendary
        case .savingThrowForcedSpell: savingThrowForcedSpell = base.savingThrowForcedSpell
        case .footer: footer = base.footer
        case .srd: srd = base.srd
        case .srd52: srd52 = base.srd52
        case .basicRules: basicRules = base.basicRules
        case .basicRules2024: basicRules2024 = base.basicRules2024
        case .isLegacy: isLegacy = base.isLegacy
        case .summonedBySpell: summonedBySpell = base.summonedBySpell
        case .summonedBySpellLevel: summonedBySpellLevel = base.summonedBySpellLevel
        case .summonedByClass: summonedByClass = base.summonedByClass
        case .summonedScaleByPlayerLevel: summonedScaleByPlayerLevel = base.summonedScaleByPlayerLevel
        case .hasFluff: hasFluff = base.hasFluff
        case .hasFluffImages: hasFluffImages = base.hasFluffImages
        case .versions: versions = base.versions
        }
    }
}
