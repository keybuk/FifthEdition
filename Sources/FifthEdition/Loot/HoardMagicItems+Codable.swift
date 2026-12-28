//
//  HoardMagicItems+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension HoardMagicItems: Codable {
    enum CodingKeys: String, CodingKey {
        case type
        case rows = "typeTable"
        case amount
    }

    /// String that stands for the table for the level of the characters, in place of the type of a table.
    private static let characterLevelType = "randomByLevel"

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        table = if container.contains(.rows) {
            // {"typeTable": [{"min": 1, "max": 34, "type": "A", "typeAltChoose": {...}}, ...], "amount": "1d8"}
            try .rolled(container.decode([Row].self, forKey: .rows))
        } else if try container.decode(String.self, forKey: .type) == Self.characterLevelType {
            // {"type": "randomByLevel", "amount": "1d4"}
            .characterLevel
        } else {
            // {"type": "A", "amount": "1d6"}
            try .fixed(container.decode(MagicItemTable.TableType.self, forKey: .type))
        }
        amount = try container.decode(Dice.self, forKey: .amount)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch table {
        case .characterLevel: try container.encode(Self.characterLevelType, forKey: .type)
        case let .fixed(type): try container.encode(type, forKey: .type)
        case let .rolled(rows): try container.encode(rows, forKey: .rows)
        }
        try container.encode(amount, forKey: .amount)
    }
}

extension HoardMagicItems.Row: Codable {
    enum CodingKeys: String, CodingKey {
        case min
        case max
        case type
        case alternative = "typeAltChoose"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        rolls = try container.decodeRange(from: .min, to: .max)
        type = try container.decode(MagicItemTable.TableType.self, forKey: .type)
        alternative = try container.decode(MagicItemFilter.self, forKey: .alternative)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeRange(rolls, from: .min, to: .max)
        try container.encode(type, forKey: .type)
        try container.encode(alternative, forKey: .alternative)
    }
}
