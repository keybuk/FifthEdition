//
//  SpellCompendium+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//
//  Derived from schema/site/spells/spells.json
//  Version: 1.9.29

extension SpellCompendium {
    enum CodingKeys: String, CodingKey {
        case spell
        case meta = "_meta"
    }
}
