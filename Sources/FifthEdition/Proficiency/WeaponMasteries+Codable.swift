//
//  WeaponMasteries+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension WeaponMasteries: Codable {
    enum CodingKeys: String, CodingKey {
        case weapons = "itemMasteries"
        case progression = "itemMasteriesProgression"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if (try? container.decode(Bool.self, forKey: .weapons)) == true {
            // true
            weapons = []
        } else {
            // [{"choose": {"fromFilter": "type=simple weapon", "count": 1}}]
            weapons = try container.decodeIfPresent([WeaponProficiencies].self, forKey: .weapons) ?? []
        }
        progression = try container.decodeIfPresent([Int: Int].self, forKey: .progression) ?? [:]
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        if weapons.isEmpty {
            try container.encode(true, forKey: .weapons)
        } else {
            try container.encode(weapons, forKey: .weapons)
        }
        try container.encodeIfPresent(!progression.isEmpty ? progression : nil, forKey: .progression)
    }
}
