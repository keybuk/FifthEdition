//
//  ClassTableGroup+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

extension ClassTableGroup: Codable {
    enum CodingKeys: String, CodingKey {
        case title
        case subclasses
        case columns = "colLabels"
        case rows
        case spellSlots = "rowsSpellProgression"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        title = try container.decodeIfPresent(String.self, forKey: .title)
        subclasses = try container.decodeIfPresent(Set<UID>.self, forKey: .subclasses) ?? []
        columns = try container.decode([String].self, forKey: .columns)
        rows = if container.contains(.spellSlots) {
            // [[2, 0, 0, 0, 0, 0, 0, 0, 0], [3, 0, 0, 0, 0, 0, 0, 0, 0], ...]
            try .spellSlots(container.decode([[Int]].self, forKey: .spellSlots))
        } else {
            // [[2, {"type": "bonus", "value": 2}], [2, {"type": "bonus", "value": 2}], ...]
            try .entries(container.decode([[Entry]].self, forKey: .rows))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(title, forKey: .title)
        try container.encodeIfPresent(
            !subclasses.isEmpty ? subclasses : nil,
            forKey: .subclasses,
            configuration: .object,
        )
        try container.encode(columns, forKey: .columns)
        switch rows {
        case let .entries(rows): try container.encode(rows, forKey: .rows)
        case let .spellSlots(rows): try container.encode(rows, forKey: .spellSlots)
        }
    }
}
