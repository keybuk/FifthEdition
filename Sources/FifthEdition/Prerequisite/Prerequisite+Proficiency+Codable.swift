//
//  Prerequisite+Proficiency+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Prerequisite.Proficiency: Codable {
    enum CodingKeys: String, CodingKey {
        case armor
        case weapon
        case weapons = "weaponGroup"
        case skills = "skill"
        case tools = "tool"
    }

    public init(from decoder: any Decoder) throws {
        // Value is an object with one key.
        let container = try decoder.container(keyedBy: CodingKeys.self)
        guard container.allKeys.count == 1, let key = container.allKeys.first else {
            throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                    debugDescription: "Proficiency must have one known key"))
        }

        self = switch key {
        // "armor": "medium"
        case .armor: try .armor(container.decode(ArmorCategory.self, forKey: key))
        // "weapon": "martial"
        case .weapon: try .weapon(container.decode(WeaponCategory.self, forKey: key))
        // "weaponGroup": "martial"
        case .weapons: try .weapons(container.decode(WeaponCategory.self, forKey: key))
        // "skill": true
        // "skill": ["medicine"]
        case .skills:
            if (try? container.decode(Bool.self, forKey: key)) == true {
                .skills([])
            } else {
                try .skills(container.decode(Set<Skill>.self, forKey: key))
            }
        // "tool": true
        // "tool": ["painter's supplies"]
        case .tools:
            if (try? container.decode(Bool.self, forKey: key)) == true {
                .tools([])
            } else {
                try .tools(container.decode(Set<Tool>.self, forKey: key))
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .armor(category): try container.encode(category, forKey: .armor)
        case .skills([]): try container.encode(true, forKey: .skills)
        case let .skills(skills): try container.encode(skills, forKey: .skills)
        case .tools([]): try container.encode(true, forKey: .tools)
        case let .tools(tools): try container.encode(tools, forKey: .tools)
        case let .weapon(category): try container.encode(category, forKey: .weapon)
        case let .weapons(category): try container.encode(category, forKey: .weapons)
        }
    }
}
