//
//  SpellReplacement+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension SpellReplacement: Codable {
    enum CodingKeys: String, CodingKey {
        case spell = "replace"
        case replacements = "with"
    }

    public init(from decoder: any Decoder) throws {
        // {"replace": "{@spell fly}", "with": "{@spell sending}"}, or an array of spells under "with".
        let container = try decoder.container(keyedBy: CodingKeys.self)
        spell = try container.decode(Spellcasting.Spell.self, forKey: .spell)
        replacements = if (try? container.nestedUnkeyedContainer(forKey: .replacements)) != nil {
            try container.decode([Spellcasting.Spell].self, forKey: .replacements)
        } else {
            try [container.decode(Spellcasting.Spell.self, forKey: .replacements)]
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(spell, forKey: .spell)
        try container.encode(replacements, forKey: .replacements)
    }
}
