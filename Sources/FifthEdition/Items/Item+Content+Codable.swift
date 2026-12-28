//
//  Item+Content+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Item.Content: Codable {
    enum CodingKeys: String, CodingKey {
        case item
        case special
        case quantity
    }

    public init(from decoder: any Decoder) throws {
        // "arrow|phb"
        if let string = try? decoder.singleValueContainer().decode(String.self) {
            kind = .item(UID(string: string) ?? UID(string, source: "DMG"))
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        kind = if let special = try container.decodeIfPresent(String.self, forKey: .special) {
            // {"special": "wooden stake", "quantity": 3}
            .special(special)
        } else {
            // {"item": "arrow|phb", "quantity": 20}
            try .item(container.decode(UID.self, forKey: .item, configuration: .defaultSource("DMG")))
        }
        quantity = try container.decodeIfPresent(Int.self, forKey: .quantity) ?? 1
    }

    public func encode(to encoder: any Encoder) throws {
        // A single item is coded as a string.
        if case let .item(uid) = kind, quantity == 1 {
            var container = encoder.singleValueContainer()
            try container.encode(uid)
            return
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        switch kind {
        case let .item(uid): try container.encode(uid, forKey: .item)
        case let .special(name): try container.encode(name, forKey: .special)
        }
        try container.encodeIfPresent(quantity != 1 ? quantity : nil, forKey: .quantity)
    }
}
