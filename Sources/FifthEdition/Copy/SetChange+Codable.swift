//
//  SetChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Foundation

extension SetChange: Decodable where Element: Decodable {
    public init(from decoder: any Decoder) throws {
        let container = try? decoder.container(keyedBy: CodingKeys.self)

        // Items may be written as a single item.
        let items: Set<Element>? = if let container, container.contains(.items) {
            if (try? container.nestedUnkeyedContainer(forKey: .items)) != nil {
                try container.decode(Set<Element>.self, forKey: .items)
            } else {
                try [container.decode(Element.self, forKey: .items)]
            }
        } else {
            nil
        }

        try self.init(from: decoder, items: items)
    }
}

extension SetChange: DecodableWithConfiguration where Element: DecodableWithConfiguration {
    public init(from decoder: any Decoder, configuration: Element.DecodingConfiguration) throws {
        let container = try? decoder.container(keyedBy: CodingKeys.self)

        // Items may be written as a single item.
        let items: Set<Element>? = if let container, container.contains(.items) {
            if (try? container.nestedUnkeyedContainer(forKey: .items)) != nil {
                try container.decode(Set<Element>.self, forKey: .items, configuration: configuration)
            } else {
                try [container.decode(Element.self, forKey: .items, configuration: configuration)]
            }
        } else {
            nil
        }

        try self.init(from: decoder, items: items)
    }
}

extension SetChange {
    enum CodingKeys: String, CodingKey {
        case mode
        case items
        case force
    }

    /// Decodes a change, given its items.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - items: Items under the `items` key, which each kind of element decodes in its own way, or `nil` when there
    ///     are none.
    /// - Throws: `DecodingError` when the change is not valid for a set.
    private init(from decoder: any Decoder, items: Set<Element>?) throws {
        // The only change written as a string removes every item.
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            guard value == "remove" else {
                throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath,
                                                        debugDescription: "Unknown set change: \(value)"))
            }
            self = .removeAll
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        let mode = try container.decode(String.self, forKey: .mode)
        guard let items else {
            throw DecodingError.keyNotFound(CodingKeys.items,
                                            .init(codingPath: container.codingPath,
                                                  debugDescription: "Set change without items: \(mode)"))
        }

        switch mode {
        case "appendArr", "appendIfNotExistsArr":
            // {"mode": "appendIfNotExistsArr", "items": ["fire"]}
            self = .append(items, ifMissing: mode == "appendIfNotExistsArr")
        case "removeArr":
            // {"mode": "removeArr", "items": ["fire"], "force": true}
            self = try .remove(items, force: container.decodeIfPresent(Bool.self, forKey: .force) ?? false)
        default:
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown set change mode: \(mode)")
        }
    }
}
