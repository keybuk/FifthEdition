//
//  UID+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

extension UID: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case source
    }

    public init(from decoder: any Decoder) throws {
        // "Longsword|XPHB"
        if let string = try? decoder.singleValueContainer().decode(String.self) {
            guard let uid = Self(string: string) else {
                throw DecodingError.dataCorrupted(.init(
                    codingPath: decoder.codingPath,
                    debugDescription: "Identifier has no source: \(string)",
                ))
            }
            self = uid
            return
        }

        // {"name": "Longsword", "source": "XPHB"}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        source = try container.decode(String.self, forKey: .source)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(string)
    }
}

extension UID: DecodableWithConfiguration {
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        // "Longsword"
        if let string = try? decoder.singleValueContainer().decode(String.self), Self(string: string) == nil {
            switch configuration {
            case let .defaultSource(source): self.init(string, source: source)
            }
            return
        }

        try self.init(from: decoder)
    }
}

extension UID: EncodableWithConfiguration {
    public func encode(to encoder: any Encoder, configuration: EncodingConfiguration) throws {
        switch configuration {
        case .object:
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode(name, forKey: .name)
            try container.encode(source, forKey: .source)
        }
    }
}

public extension UID {
    /// Configuration for decoding an identifier that may leave out its source.
    ///
    /// ```swift
    /// let container = try decoder.container(keyedBy: CodingKeys.self)
    /// baseItem = try container.decode(UID.self, forKey: .baseItem, configuration: .defaultSource("PHB"))
    /// items = try container.decode([UID].self, forKey: .items, configuration: .defaultSource("DMG"))
    /// ```
    enum DecodingConfiguration: Equatable, Hashable, Sendable {
        /// Use this source for an identifier that names none.
        case defaultSource(_ source: String)
    }
}

public extension UID {
    /// Configuration for encoding an identifier in a form other than a string.
    ///
    /// ```swift
    /// var container = encoder.container(keyedBy: CodingKeys.self)
    /// try container.encode(legendaryGroup, forKey: .legendaryGroup, configuration: .object)
    /// ```
    enum EncodingConfiguration: Equatable, Hashable, Sendable {
        /// Encode the identifier as an object holding its name and source.
        case object
    }
}
