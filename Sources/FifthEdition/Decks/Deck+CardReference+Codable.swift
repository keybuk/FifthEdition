//
//  Deck+CardReference+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension Deck.CardReference: Codable {
    enum CodingKeys: String, CodingKey {
        case identifier = "uid"
        case count
        case isReplaced = "replacement"
    }

    public init(from decoder: any Decoder) throws {
        // "Fool|Deck of Many Things|DMG"
        if let string = try? decoder.singleValueContainer().decode(String.self) {
            guard let identifier = Card.Identifier(string: string) else {
                throw DecodingError.dataCorrupted(DecodingError.Context(
                    codingPath: decoder.codingPath,
                    debugDescription: "Invalid identifier of a card: \(string)",
                ))
            }
            self.init(identifier)
            return
        }

        // {"uid": "Sun|Deck of Many Things|DMG", "count": 2, "replacement": true}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let string = try container.decode(String.self, forKey: .identifier)
        guard let identifier = Card.Identifier(string: string) else {
            throw DecodingError.dataCorruptedError(
                forKey: .identifier,
                in: container,
                debugDescription: "Invalid identifier of a card: \(string)",
            )
        }
        try self.init(
            identifier,
            count: container.decodeIfPresent(Int.self, forKey: .count) ?? 1,
            isReplaced: container.decodeIfPresent(Bool.self, forKey: .isReplaced) ?? false,
        )
    }

    public func encode(to encoder: any Encoder) throws {
        if count == 1, !isReplaced {
            var container = encoder.singleValueContainer()
            try container.encode(identifier.string)
        } else {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(identifier.string, forKey: .identifier)
            try container.encodeIfPresent(count != 1 ? count : nil, forKey: .count)
            try container.encodeIfPresent(isReplaced ? true : nil, forKey: .isReplaced)
        }
    }
}
