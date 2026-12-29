//
//  Tool+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/24/26.
//

extension Gear: Codable {
    enum CodingKeys: String, CodingKey {
        case item
        case quantity
        case displayName
    }

    public init(from decoder: any Decoder) throws {
        // "chain mail|xphb"
        if (try? decoder.singleValueContainer().decode(String.self)) != nil {
            uid = try UID(from: decoder)
            return
        }

        // {"item": "dagger|xphb", "quantity": 6, "displayName": "Silvered Dagger"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        uid = try container.decode(UID.self, forKey: .item)
        quantity = try container.decodeIfPresent(Int.self, forKey: .quantity) ?? 1
        displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
    }

    public func encode(to encoder: any Encoder) throws {
        if quantity == 1, displayName == nil {
            var container = encoder.singleValueContainer()
            try container.encode(uid)
        } else {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(uid, forKey: .item)
            try container.encodeIfPresent(quantity != 1 ? quantity : nil, forKey: .quantity)
            try container.encodeIfPresent(displayName, forKey: .displayName)
        }
    }
}
