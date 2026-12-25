//
//  SetChange+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Foundation

extension SetChange: Codable where Element: Codable {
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

        try self.init(from: decoder, items: items) { container in
            try container.decode(Element.self, forKey: .replace)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        try encode(to: encoder) { container, items in
            try container.encode(items, forKey: .items)
        } encodeReplaced: { container, item in
            try container.encode(item, forKey: .replace)
        }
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

        try self.init(from: decoder, items: items) { container in
            try container.decode(Element.self, forKey: .replace, configuration: configuration)
        }
    }
}

extension SetChange: EncodableWithConfiguration where Element: EncodableWithConfiguration {
    public func encode(to encoder: any Encoder, configuration: Element.EncodingConfiguration) throws {
        try encode(to: encoder) { container, items in
            try container.encode(items, forKey: .items, configuration: configuration)
        } encodeReplaced: { container, item in
            try container.encode(item, forKey: .replace, configuration: configuration)
        }
    }
}

extension SetChange {
    enum CodingKeys: String, CodingKey {
        case mode
        case replace
        case items
        case force
    }

    enum TargetCodingKeys: String, CodingKey {
        case index
    }

    /// Decodes a change, given its items.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - items: Items of the change, which each kind of element decodes in its own way, or `nil` when there are
    ///     none.
    ///   - decodeReplaced: Function that decodes the item that the change replaces, which each kind of element decodes
    ///     in its own way.
    /// - Throws: `DecodingError` when the change is not valid for a set.
    private init(
        from decoder: any Decoder,
        items: Set<Element>?,
        decodeReplaced: (KeyedDecodingContainer<CodingKeys>) throws -> Element,
    ) throws {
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
        case "appendArr", "appendIfNotExistsArr", "prependArr":
            // {"mode": "appendIfNotExistsArr", "items": ["fire"]}; the start of a set is no different from its end.
            self = .append(items, ifMissing: mode == "appendIfNotExistsArr")
        case "removeArr":
            // {"mode": "removeArr", "items": ["fire"], "force": true}
            self = try .remove(items, force: container.decodeIfPresent(Bool.self, forKey: .force) ?? false)
        case "replaceArr":
            // {"mode": "replaceArr", "replace": "fire", "items": ["cold"]}
            // {"mode": "replaceArr", "replace": {"index": 0}, "items": ["cold"]}
            if let targetContainer = try? container.nestedContainer(keyedBy: TargetCodingKeys.self, forKey: .replace),
               targetContainer.contains(.index)
            {
                // A set has no order, so the first item can be found only when there is no other.
                guard try targetContainer.decode(Int.self, forKey: .index) == 0 else {
                    throw DecodingError.dataCorruptedError(forKey: .index,
                                                           in: targetContainer,
                                                           debugDescription: "Only a first item can be found")
                }
                self = .replaceOnly(with: items)
            } else {
                self = try .replace(decodeReplaced(container), with: items)
            }
        default:
            throw DecodingError.dataCorruptedError(forKey: .mode,
                                                   in: container,
                                                   debugDescription: "Unknown set change mode: \(mode)")
        }
    }

    /// Encodes a change, given a way to encode its items.
    /// - Parameters:
    ///   - encoder: Encoder to write data to.
    ///   - encodeItems: Function that encodes the items of the change, which each kind of element encodes in its own
    ///     way.
    ///   - encodeReplaced: Function that encodes the item that the change replaces, which each kind of element encodes
    ///     in its own way.
    /// - Throws: `EncodingError` when an item is not valid.
    private func encode(
        to encoder: any Encoder,
        encodeItems: (inout KeyedEncodingContainer<CodingKeys>, Set<Element>) throws -> Void,
        encodeReplaced: (inout KeyedEncodingContainer<CodingKeys>, Element) throws -> Void,
    ) throws {
        switch self {
        case let .append(items, ifMissing):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(ifMissing ? "appendIfNotExistsArr" : "appendArr", forKey: .mode)
            try encodeItems(&container, items)
        case let .remove(items, force):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("removeArr", forKey: .mode)
            try encodeItems(&container, items)
            if force {
                try container.encode(true, forKey: .force)
            }
        case .removeAll:
            var container = encoder.singleValueContainer()
            try container.encode("remove")
        case let .replace(item, items):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("replaceArr", forKey: .mode)
            try encodeReplaced(&container, item)
            try encodeItems(&container, items)
        case let .replaceOnly(items):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("replaceArr", forKey: .mode)
            var targetContainer = container.nestedContainer(keyedBy: TargetCodingKeys.self, forKey: .replace)
            try targetContainer.encode(0, forKey: .index)
            try encodeItems(&container, items)
        }
    }
}
