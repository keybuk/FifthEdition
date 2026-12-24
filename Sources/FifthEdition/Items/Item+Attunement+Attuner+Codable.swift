//
//  Item+Attunement+Attuner+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Item.Attunement.Attuner: Codable {
    enum CodingKeys: String, CodingKey {
        case background
        case species = "race"
        case creatureType
        case size
        case characterClass = "class"
        case language = "languageProficiency"
        case skill = "skillProficiency"
        case alignments = "alignment"
        case isSpellcaster = "spellcasting"
        case isPsionic = "psionics"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if container.contains(.background) {
            background = try container.decodeUID(forKey: .background, defaultSource: "PHB")
        }
        if container.contains(.species) {
            species = try container.decodeUID(forKey: .species, defaultSource: "PHB")
        }
        creatureType = try container.decodeIfPresent(CreatureType.self, forKey: .creatureType)
        size = try container.decodeIfPresent(Size.self, forKey: .size)
        if container.contains(.characterClass) {
            characterClass = try container.decodeUID(forKey: .characterClass, defaultSource: "PHB")
        }
        language = try container.decodeIfPresent(Language.self, forKey: .language)
        skill = try container.decodeIfPresent(Skill.self, forKey: .skill)
        alignments = try container.decodeIfPresent(Creature.Alignments.self, forKey: .alignments)

        let abilitiesContainer = try decoder.container(keyedBy: DynamicCodingKey.self)
        minimumAbilityScores = try Ability.allCases.reduce(into: [:]) { scores, ability in
            // {"int": 3}
            scores[ability] = try abilitiesContainer.decodeIfPresent(
                Int.self,
                forKey: DynamicCodingKey(ability.abbreviation),
            )
        }
        isSpellcaster = try container.decodeIfPresent(Bool.self, forKey: .isSpellcaster) ?? false
        isPsionic = try container.decodeIfPresent(Bool.self, forKey: .isPsionic) ?? false
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(background?.string, forKey: .background)
        try container.encodeIfPresent(species?.string, forKey: .species)
        try container.encodeIfPresent(creatureType, forKey: .creatureType)
        try container.encodeIfPresent(size, forKey: .size)
        try container.encodeIfPresent(characterClass?.string, forKey: .characterClass)
        try container.encodeIfPresent(language, forKey: .language)
        try container.encodeIfPresent(skill, forKey: .skill)
        try container.encodeIfPresent(alignments, forKey: .alignments)

        var abilitiesContainer = encoder.container(keyedBy: DynamicCodingKey.self)
        for (ability, score) in minimumAbilityScores {
            try abilitiesContainer.encode(score, forKey: DynamicCodingKey(ability.abbreviation))
        }
        try container.encodeIfPresent(isSpellcaster ? true : nil, forKey: .isSpellcaster)
        try container.encodeIfPresent(isPsionic ? true : nil, forKey: .isPsionic)
    }
}
