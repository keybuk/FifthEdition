//
//  WeaponProficiencies+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension WeaponProficiencies: Codable {
    enum CodingKeys: String, CodingKey {
        case all
        case choose
        case firearms
        case improvised
    }

    enum FilterCodingKeys: String, CodingKey {
        case fromFilter
    }

    public init(from decoder: any Decoder) throws {
        // Value is an object, whose keys are the names of categories and weapons, as well as the coding keys.
        let container = try decoder.container(keyedBy: DynamicCodingKey.self)
        for key in container.allKeys {
            switch CodingKeys(stringValue: key.stringValue) {
            // "all": {"fromFilter": "type=martial weapon|miscellaneous=mundane"}
            case .all:
                let filterContainer = try container.nestedContainer(keyedBy: FilterCodingKeys.self, forKey: key)
                try weapons.insert(.matching(filter: filterContainer.decode(String.self, forKey: .fromFilter)))
            // "choose": {"fromFilter": "type=martial weapon|miscellaneous=mundane", "count": 2}
            case .choose:
                choice = try container.decode(Choice.self, forKey: key)
            // "firearms": true
            case .firearms where try container.decode(Bool.self, forKey: key):
                weapons.insert(.firearms)
            // "improvised": true
            case .improvised where try container.decode(Bool.self, forKey: key):
                weapons.insert(.improvised)
            case .firearms, .improvised:
                break
            // "martial": true
            // "longsword|phb": true
            case nil:
                let weapon: WeaponProficiency
                if let category = WeaponCategory(rawValue: key.stringValue) {
                    weapon = .category(category)
                } else if let uid = UID(string: key.stringValue) {
                    weapon = .weapon(uid)
                } else {
                    throw DecodingError.dataCorruptedError(
                        forKey: key,
                        in: container,
                        debugDescription: "Unknown weapon proficiency: \(key.stringValue)",
                    )
                }
                if try container.decode(Bool.self, forKey: key) {
                    weapons.insert(weapon)
                }
            }
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: DynamicCodingKey.self)
        for weapon in weapons {
            switch weapon {
            case let .category(category):
                try container.encode(true, forKey: DynamicCodingKey(category.rawValue))
            case .firearms:
                try container.encode(true, forKey: DynamicCodingKey(CodingKeys.firearms.stringValue))
            case .improvised:
                try container.encode(true, forKey: DynamicCodingKey(CodingKeys.improvised.stringValue))
            case let .matching(filter: filter):
                var filterContainer = container.nestedContainer(
                    keyedBy: FilterCodingKeys.self,
                    forKey: DynamicCodingKey(CodingKeys.all.stringValue),
                )
                try filterContainer.encode(filter, forKey: .fromFilter)
            case let .weapon(uid):
                try container.encode(true, forKey: DynamicCodingKey(uid.string))
            }
        }
        try container.encodeIfPresent(choice, forKey: DynamicCodingKey(CodingKeys.choose.stringValue))
    }
}

extension WeaponProficiencies.Choice: Codable {
    enum CodingKeys: String, CodingKey {
        case filter = "fromFilter"
        case count
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        filter = try container.decode(String.self, forKey: .filter)
        count = try container.decodeIfPresent(Int.self, forKey: .count) ?? 1
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(filter, forKey: .filter)
        try container.encodeIfPresent(count != 1 ? count : nil, forKey: .count)
    }
}
