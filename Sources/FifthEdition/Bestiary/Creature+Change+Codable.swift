//
//  Creature+Change+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation

extension Creature.Change: Codable {
    enum CodingKeys: String, CodingKey {
        case sizeNote
        case hitPoints = "hp"
        case savingThrows = "save"
        case skills = "skill"
        case damageVulnerabilities = "vulnerable"
        case damageResistances = "resist"
        case damageImmunities = "immune"
        case conditionImmunities = "conditionImmune"
        case languages
        case spellcasting
        case trait
        case actionHeader
        case action
        case bonusHeader
        case bonus
        case reactionHeader
        case reaction
        case legendaryHeader
        case legendary
        case mythicHeader
        case mythic
        case variants = "variant"
        case traitTags
        case actionTags
        case languageTags
        case senseTags
        case spellcastingTags
        case damageDealt = "damageTags"
        case damageDealtSpell = "damageTagsSpell"
        case damageDealtLegendary = "damageTagsLegendary"
        case miscTags
        case equipment = "attachedItems"
        case conditionInflict
        case conditionInflictLegendary
        case conditionInflictSpell
        case savingThrowForced
        case savingThrowForcedLegendary
        case savingThrowForcedSpell
        case entries = "*"
        case other = "_"
    }

    enum OtherCodingKeys: String, CodingKey {
        case mode
        case name
        case prop
        case value
    }

    public init(from decoder: any Decoder) throws {
        // Changes the creature can't make yet would otherwise be lost. A key of any name can hold changes that name
        // what they change by their mode, such as {"Spellcasting": {"mode": "addSpells", ...}}.
        let keysContainer = try decoder.container(keyedBy: DynamicCodingKey.self)
        let keys = keysContainer.allKeys.sorted { $0.stringValue < $1.stringValue }
        for key in keys where CodingKeys(stringValue: key.stringValue) == nil {
            guard try keysContainer.changeDecoders(forKey: key).allSatisfy(\.isOtherChange) else {
                throw DecodingError.dataCorruptedError(forKey: key,
                                                       in: keysContainer,
                                                       debugDescription: "Unknown change: \(key.stringValue)")
            }
        }

        // {"resist": {"mode": "appendArr", ...}, "trait": [...], "*": {"mode": "replaceTxt", ...}}: each key holds one
        // change or an array of them, and "*" holds the text changes for every list of entries.
        let container = try decoder.container(keyedBy: CodingKeys.self)
        size = try container.decodeChanges(forKey: .sizeNote)
        hitPoints = try container.decodeChanges(forKey: .hitPoints)
        savingThrows = try container.decodeChanges(forKey: .savingThrows)
        skills = try container.decodeChanges(forKey: .skills)
        damageVulnerabilities = try container.decodeChanges(forKey: .damageVulnerabilities,
                                                            configuration: .damageVulnerability)
        damageResistances = try container.decodeChanges(forKey: .damageResistances, configuration: .damageResistance)
        damageImmunities = try container.decodeChanges(forKey: .damageImmunities, configuration: .damageImmunity)
        conditionImmunities = try container.decodeChanges(forKey: .conditionImmunities,
                                                          configuration: .conditionImmunity)
        languages = try container.decodeChanges(forKey: .languages)
        spellcasting = try container.decodeChanges(forKey: .spellcasting)
        trait = try container.decodeChanges(forKey: .trait)
        actionHeader = try container.decodeChanges(forKey: .actionHeader)
        action = try container.decodeChanges(forKey: .action)
        bonusHeader = try container.decodeChanges(forKey: .bonusHeader)
        bonus = try container.decodeChanges(forKey: .bonus)
        reactionHeader = try container.decodeChanges(forKey: .reactionHeader)
        reaction = try container.decodeChanges(forKey: .reaction)
        legendaryHeader = try container.decodeChanges(forKey: .legendaryHeader)
        legendary = try container.decodeChanges(forKey: .legendary)
        mythicHeader = try container.decodeChanges(forKey: .mythicHeader)
        mythic = try container.decodeChanges(forKey: .mythic)
        variants = try container.decodeChanges(forKey: .variants)
        traitTags = try container.decodeChanges(forKey: .traitTags)
        actionTags = try container.decodeChanges(forKey: .actionTags)
        languageTags = try container.decodeChanges(forKey: .languageTags, configuration: .tag)
        senseTags = try container.decodeChanges(forKey: .senseTags, configuration: .tag)
        spellcastingTags = try container.decodeChanges(forKey: .spellcastingTags, configuration: .tag)
        damageDealt = try container.decodeChanges(forKey: .damageDealt, configuration: .tag)
        damageDealtSpell = try container.decodeChanges(forKey: .damageDealtSpell, configuration: .tag)
        damageDealtLegendary = try container.decodeChanges(forKey: .damageDealtLegendary, configuration: .tag)
        miscTags = try container.decodeChanges(forKey: .miscTags, configuration: .tag)
        equipment = try container.decodeChanges(forKey: .equipment)
        conditionInflict = try container.decodeChanges(forKey: .conditionInflict)
        conditionInflictLegendary = try container.decodeChanges(forKey: .conditionInflictLegendary)
        conditionInflictSpell = try container.decodeChanges(forKey: .conditionInflictSpell)
        savingThrowForced = try container.decodeChanges(forKey: .savingThrowForced)
        savingThrowForcedLegendary = try container.decodeChanges(forKey: .savingThrowForcedLegendary)
        savingThrowForcedSpell = try container.decodeChanges(forKey: .savingThrowForcedSpell)
        entries = try container.decodeChanges(forKey: .entries)

        // Changes that name what they change by their mode go at the end of the property each changes, whatever key
        // holds them, and those under "_" after the rest.
        for key in keys where key.stringValue != CodingKeys.other.stringValue {
            for decoder in try keysContainer.changeDecoders(forKey: key) where decoder.isOtherChange {
                try appendOther(from: decoder)
            }
        }
        if container.contains(.other) {
            for decoder in try container.changeDecoders(forKey: .other) {
                try appendOther(from: decoder)
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        // Limits to the size, proficiencies, and changes to one spellcasting entry, can only be under "_", which comes
        // after the changes under each property's own key.
        let (sizeNote, otherSize) = try size.partitionedOther(codingPath: encoder.codingPath) {
            if case .limit = $0 { true } else { false }
        }
        let (savingThrows, otherSavingThrows) = try savingThrows.partitionedOther(codingPath: encoder.codingPath) {
            if case .addProficiency = $0 { true } else { false }
        }
        let (skills, otherSkills) = try skills.partitionedOther(codingPath: encoder.codingPath) {
            if case .addProficiency = $0 { true } else { false }
        }
        let (spellcasting, otherSpellcasting) = try spellcasting.partitionedOther(codingPath: encoder.codingPath) {
            if case .change = $0 { true } else { false }
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeChanges(sizeNote, forKey: .sizeNote)
        try container.encodeChanges(hitPoints, forKey: .hitPoints)
        try container.encodeChanges(savingThrows, forKey: .savingThrows)
        try container.encodeChanges(skills, forKey: .skills)
        try container.encodeChanges(damageVulnerabilities,
                                    forKey: .damageVulnerabilities,
                                    configuration: .damageVulnerability)
        try container.encodeChanges(damageResistances, forKey: .damageResistances, configuration: .damageResistance)
        try container.encodeChanges(damageImmunities, forKey: .damageImmunities, configuration: .damageImmunity)
        try container.encodeChanges(conditionImmunities,
                                    forKey: .conditionImmunities,
                                    configuration: .conditionImmunity)
        try container.encodeChanges(languages, forKey: .languages)
        try container.encodeChanges(spellcasting, forKey: .spellcasting)
        try container.encodeChanges(trait, forKey: .trait)
        try container.encodeChanges(actionHeader, forKey: .actionHeader)
        try container.encodeChanges(action, forKey: .action)
        try container.encodeChanges(bonusHeader, forKey: .bonusHeader)
        try container.encodeChanges(bonus, forKey: .bonus)
        try container.encodeChanges(reactionHeader, forKey: .reactionHeader)
        try container.encodeChanges(reaction, forKey: .reaction)
        try container.encodeChanges(legendaryHeader, forKey: .legendaryHeader)
        try container.encodeChanges(legendary, forKey: .legendary)
        try container.encodeChanges(mythicHeader, forKey: .mythicHeader)
        try container.encodeChanges(mythic, forKey: .mythic)
        try container.encodeChanges(variants, forKey: .variants)
        try container.encodeChanges(traitTags, forKey: .traitTags)
        try container.encodeChanges(actionTags, forKey: .actionTags)
        try container.encodeChanges(languageTags, forKey: .languageTags, configuration: .tag)
        try container.encodeChanges(senseTags, forKey: .senseTags, configuration: .tag)
        try container.encodeChanges(spellcastingTags, forKey: .spellcastingTags, configuration: .tag)
        try container.encodeChanges(damageDealt, forKey: .damageDealt, configuration: .tag)
        try container.encodeChanges(damageDealtSpell, forKey: .damageDealtSpell, configuration: .tag)
        try container.encodeChanges(damageDealtLegendary, forKey: .damageDealtLegendary, configuration: .tag)
        try container.encodeChanges(miscTags, forKey: .miscTags, configuration: .tag)
        try container.encodeChanges(equipment, forKey: .equipment)
        try container.encodeChanges(conditionInflict, forKey: .conditionInflict)
        try container.encodeChanges(conditionInflictLegendary, forKey: .conditionInflictLegendary)
        try container.encodeChanges(conditionInflictSpell, forKey: .conditionInflictSpell)
        try container.encodeChanges(savingThrowForced, forKey: .savingThrowForced)
        try container.encodeChanges(savingThrowForcedLegendary, forKey: .savingThrowForcedLegendary)
        try container.encodeChanges(savingThrowForcedSpell, forKey: .savingThrowForcedSpell)
        try container.encodeChanges(entries, forKey: .entries)

        // Removing every item is under each property's own key, so "_" never sets a property.
        let entryChanges = otherSpellcasting.compactMap { change -> SpellcastingEntryChange? in
            guard case let .change(target, change) = change else { return nil }
            return SpellcastingEntryChange(target: target, change: change)
        }
        let others: [[any Encodable]] = [otherSavingThrows, senses, otherSkills, entryChanges, otherSize, challenge]
        if others.contains(where: { !$0.isEmpty }) {
            var othersContainer = container.nestedUnkeyedContainer(forKey: .other)
            for other in others.joined() {
                try othersContainer.encode(other)
            }
        }
    }
}

private extension Creature.Change {
    /// Mode of a change that names what it changes, rather than taking it from its key.
    enum OtherMode: String {
        // 5etools makes these changes in the same way whatever key holds them.

        /// Adds proficiency in every saving throw.
        case addAllSaves

        /// Adds proficiency in every skill.
        case addAllSkills

        /// Adds proficiency in saving throws.
        case addSaves

        /// Adds senses.
        case addSenses

        /// Adds proficiency in skills.
        case addSkills

        /// Adds spells to a spellcasting entry.
        case addSpells

        /// Limits the size.
        case maxSize

        /// Removes spells from a spellcasting entry.
        case removeSpells

        /// Replaces spells of a spellcasting entry.
        case replaceSpells

        /// Multiplies the experience points.
        case scalarMultXp
    }
}

private extension Creature.Change {
    /// Change to one spellcasting entry, together with the way it finds the entry.
    struct SpellcastingEntryChange: Encodable {
        /// Way in which the change finds the spellcasting entry.
        var target: ListChange<Spellcasting>.Target

        /// Change to the spellcasting entry.
        var change: SpellcastingChange

        func encode(to encoder: any Encoder) throws {
            // Without a name, the change is to the first spellcasting entry.
            try change.encode(to: encoder)
            switch target {
            case .index(0):
                break
            case let .named(name):
                var container = encoder.container(keyedBy: OtherCodingKeys.self)
                try container.encode(name, forKey: .name)
            case .index, .matching:
                let context = EncodingError.Context(codingPath: encoder.codingPath,
                                                    debugDescription: "Spellcasting entry can only be found by name")
                throw EncodingError.invalidValue(target, context)
            }
        }
    }
}

private extension Creature.Change {
    /// Decodes a change that names what it changes, and appends it to the changes of the property it changes.
    /// - Parameter decoder: Decoder of the change.
    /// - Throws: `DecodingError` when the change is not valid.
    mutating func appendOther(from decoder: any Decoder) throws {
        // These are changes to properties that have no key of their own, or that their key's changes can't describe.
        // Each goes at the end of the list of the property it changes, since 5etools makes those under "_" after the
        // others.
        let container = try decoder.container(keyedBy: OtherCodingKeys.self)
        let mode = try container.decode(String.self, forKey: .mode)
        switch OtherMode(rawValue: mode) {
        case .addSaves, .addAllSaves:
            // {"mode": "addSaves", "saves": {"con": 1}}
            try savingThrows.append(BonusChange(from: decoder))
        case .addSenses:
            // {"mode": "addSenses", "senses": {"type": "darkvision", "range": 60}}
            try senses.append(SenseChange(from: decoder))
        case .addSkills, .addAllSkills:
            // {"mode": "addSkills", "skills": {"perception": 1}}
            try skills.append(BonusChange(from: decoder))
        case .addSpells, .removeSpells, .replaceSpells:
            // {"mode": "addSpells", "name": "Innate Spellcasting", "will": ["{@spell darkness}"]}
            let target: ListChange<Spellcasting>.Target = if let name = try container.decodeIfPresent(String.self,
                                                                                                      forKey: .name)
            {
                .named(name)
            } else {
                .index(0)
            }
            try spellcasting.append(.change(target, SpellcastingChange(from: decoder)))
        case .maxSize:
            // {"mode": "maxSize", "max": "L"}
            try size.append(SizeChange(from: decoder))
        case .scalarMultXp:
            // {"mode": "scalarMultXp", "scalar": 0.5, "floor": true}
            try challenge.append(ChallengeChange(from: decoder))
        case nil where mode == "setProp":
            // {"mode": "setProp", "prop": "languages", "value": null}
            try appendRemoveAll(from: container)
        case nil:
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown change: \(mode)")
        }
    }

    /// Appends a change that removes every item of the property a change names.
    /// - Parameter container: Container of the change.
    /// - Throws: `DecodingError` when the change sets a value, or the property is not one a change can remove.
    mutating func appendRemoveAll(from container: KeyedDecodingContainer<OtherCodingKeys>) throws {
        // setProp only ever sets a property to null in the data, which removes every item.
        guard try container.decodeNil(forKey: .value) else {
            throw DecodingError.dataCorruptedError(forKey: .value,
                                                   in: container,
                                                   debugDescription: "Value other than null cannot be set")
        }

        let prop = try container.decode(String.self, forKey: .prop)
        switch CodingKeys(stringValue: prop) {
        case .sizeNote: size.append(.removeNote)
        case .hitPoints: hitPoints.append(.removeAll)
        case .savingThrows: savingThrows.append(.removeAll)
        case .skills: skills.append(.removeAll)
        case .damageVulnerabilities: damageVulnerabilities.append(.removeAll)
        case .damageResistances: damageResistances.append(.removeAll)
        case .damageImmunities: damageImmunities.append(.removeAll)
        case .conditionImmunities: conditionImmunities.append(.removeAll)
        case .languages: languages.append(.removeAll)
        case .spellcasting: spellcasting.append(.removeAll)
        case .trait: trait.append(.removeAll)
        case .actionHeader: actionHeader.append(.removeAll)
        case .action: action.append(.removeAll)
        case .bonusHeader: bonusHeader.append(.removeAll)
        case .bonus: bonus.append(.removeAll)
        case .reactionHeader: reactionHeader.append(.removeAll)
        case .reaction: reaction.append(.removeAll)
        case .legendaryHeader: legendaryHeader.append(.removeAll)
        case .legendary: legendary.append(.removeAll)
        case .mythicHeader: mythicHeader.append(.removeAll)
        case .mythic: mythic.append(.removeAll)
        case .variants: variants.append(.removeAll)
        case .traitTags: traitTags.append(.removeAll)
        case .actionTags: actionTags.append(.removeAll)
        case .languageTags: languageTags.append(.removeAll)
        case .senseTags: senseTags.append(.removeAll)
        case .spellcastingTags: spellcastingTags.append(.removeAll)
        case .damageDealt: damageDealt.append(.removeAll)
        case .damageDealtSpell: damageDealtSpell.append(.removeAll)
        case .damageDealtLegendary: damageDealtLegendary.append(.removeAll)
        case .miscTags: miscTags.append(.removeAll)
        case .equipment: equipment.append(.removeAll)
        case .conditionInflict: conditionInflict.append(.removeAll)
        case .conditionInflictLegendary: conditionInflictLegendary.append(.removeAll)
        case .conditionInflictSpell: conditionInflictSpell.append(.removeAll)
        case .savingThrowForced: savingThrowForced.append(.removeAll)
        case .savingThrowForcedLegendary: savingThrowForcedLegendary.append(.removeAll)
        case .savingThrowForcedSpell: savingThrowForcedSpell.append(.removeAll)
        case .entries, .other, nil:
            throw DecodingError.dataCorruptedError(forKey: .prop,
                                                   in: container,
                                                   debugDescription: "Unknown property: \(prop)")
        }
    }
}

private extension Decoder {
    /// Whether the change to decode names what it changes by its mode, whatever key holds it.
    var isOtherChange: Bool {
        guard let container = try? container(keyedBy: Creature.Change.OtherCodingKeys.self),
              let mode = try? container.decode(String.self, forKey: .mode)
        else {
            return false
        }
        return Creature.Change.OtherMode(rawValue: mode) != nil
    }
}

private extension KeyedDecodingContainer {
    /// Returns a decoder for each change under a key, which may hold a single change.
    /// - Parameter key: Key that holds the changes.
    /// - Returns: Decoders of the changes, or an empty array when the key is absent.
    /// - Throws: `DecodingError` when the changes can't be read.
    func changeDecoders(forKey key: Key) throws -> [any Decoder] {
        guard contains(key) else { return [] }
        guard var arrayContainer = try? nestedUnkeyedContainer(forKey: key) else {
            return try [superDecoder(forKey: key)]
        }

        var decoders: [any Decoder] = []
        while !arrayContainer.isAtEnd {
            try decoders.append(arrayContainer.superDecoder())
        }
        return decoders
    }
}

private extension KeyedDecodingContainer<Creature.Change.CodingKeys> {
    /// Decodes the changes to one property, leaving out those that name what they change by their mode.
    /// - Parameter key: Key of the property.
    /// - Returns: The changes, or an empty array when the key is absent.
    /// - Throws: `DecodingError` when a change is not valid.
    func decodeChanges<Change: Decodable>(forKey key: Key) throws -> [Change] {
        try changeDecoders(forKey: key).filter { !$0.isOtherChange }.map(Change.init(from:))
    }

    /// Decodes the changes to one set property, whose items decode with a configuration, leaving out those that name
    /// what they change by their mode.
    /// - Parameters:
    ///   - key: Key of the property.
    ///   - configuration: Configuration to decode the items with.
    /// - Returns: The changes, or an empty array when the key is absent.
    /// - Throws: `DecodingError` when a change is not valid.
    func decodeChanges<Element: DecodableWithConfiguration>(
        forKey key: Key,
        configuration: Element.DecodingConfiguration,
    ) throws -> [SetChange<Element>] {
        try changeDecoders(forKey: key).filter { !$0.isOtherChange }.map { decoder in
            try SetChange(from: decoder, configuration: configuration)
        }
    }
}

private extension KeyedEncodingContainer<Creature.Change.CodingKeys> {
    /// Encodes the changes to one property, leaving out the key when there are none.
    /// - Parameters:
    ///   - changes: Changes to the property.
    ///   - key: Key of the property.
    /// - Throws: `EncodingError` when a change is not valid.
    mutating func encodeChanges(_ changes: [some Encodable], forKey key: Key) throws {
        if !changes.isEmpty {
            try encode(changes, forKey: key)
        }
    }

    /// Encodes the changes to one set property, whose items encode with a configuration, leaving out the key when
    /// there are none.
    /// - Parameters:
    ///   - changes: Changes to the property.
    ///   - key: Key of the property.
    ///   - configuration: Configuration to encode the items with.
    /// - Throws: `EncodingError` when a change is not valid.
    mutating func encodeChanges<Element: EncodableWithConfiguration>(
        _ changes: [SetChange<Element>],
        forKey key: Key,
        configuration: Element.EncodingConfiguration,
    ) throws {
        if !changes.isEmpty {
            try encode(changes, forKey: key, configuration: configuration)
        }
    }
}

private extension Array {
    /// Splits changes into those under a property's own key, and those under "_" that come after them.
    /// - Parameters:
    ///   - codingPath: Coding path of the changes.
    ///   - isOther: Function that returns whether a change can only be under "_".
    /// - Returns: The changes under the property's own key, and those under "_".
    /// - Throws: `EncodingError` when a change under the property's own key follows one under "_".
    func partitionedOther(
        codingPath: [any CodingKey],
        isOther: (Element) -> Bool,
    ) throws -> (own: [Element], other: [Element]) {
        let index = firstIndex(where: isOther) ?? endIndex
        guard self[index...].allSatisfy(isOther) else {
            let context = EncodingError.Context(codingPath: codingPath,
                                                debugDescription: "Change cannot follow a change under _")
            throw EncodingError.invalidValue(self, context)
        }
        return (Array(self[..<index]), Array(self[index...]))
    }
}
