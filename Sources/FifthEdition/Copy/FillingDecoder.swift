//
//  FillingDecoder.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation

/// Decoder that fills each `{{variable}}` placeholder in the strings of another as it decodes them.
///
/// Placeholders are filled wherever a string is decoded, however deeply it is nested, so that one can stand for a
/// value such as a type of damage as well as for part of some text. The names of keys aren't filled.
struct FillingDecoder {
    /// Decoder whose strings are filled.
    private let decoder: any Decoder

    /// Values of the placeholders, by the name of their variable.
    private let variables: [String: String]

    /// Creates a decoder that fills the strings of another.
    /// - Parameters:
    ///   - decoder: Decoder whose strings are filled.
    ///   - variables: Values of the placeholders, by the name of their variable.
    init(_ decoder: any Decoder, variables: [String: String]) {
        self.decoder = decoder
        self.variables = variables
    }

    /// Decodes the value of the decoder, filling its strings.
    /// - Parameter type: Type of the value.
    /// - Returns: The value.
    /// - Throws: `DecodingError` when the value is not valid.
    fileprivate func decode<T: Decodable>(_ type: T.Type) throws -> T {
        switch type {
        case is String.Type:
            let text = try decoder.singleValueContainer().decode(String.self)
            return variables.reduce(text) { $0.replacing("{{\($1.key)}}", with: $1.value) } as! T
        case is URL.Type:
            // A URL codes as a string only when the container decodes it, rather than when it decodes itself.
            let text = try decode(String.self)
            guard let url = URL(string: text) else {
                throw DecodingError.dataCorrupted(.init(codingPath: codingPath,
                                                        debugDescription: "Invalid URL: \(text)"))
            }
            return url as! T
        case is Bool.Type, is any Numeric.Type:
            return try decoder.singleValueContainer().decode(type)
        default:
            return try T(from: self)
        }
    }
}

extension FillingDecoder: Decoder {
    var codingPath: [any CodingKey] {
        decoder.codingPath
    }

    var userInfo: [CodingUserInfoKey: Any] {
        decoder.userInfo
    }

    func container<Key: CodingKey>(keyedBy type: Key.Type) throws -> KeyedDecodingContainer<Key> {
        try KeyedDecodingContainer(FillingKeyedContainer(
            container: decoder.container(keyedBy: type),
            variables: variables,
        ))
    }

    func unkeyedContainer() throws -> any UnkeyedDecodingContainer {
        try FillingUnkeyedContainer(container: decoder.unkeyedContainer(), variables: variables)
    }

    func singleValueContainer() throws -> any SingleValueDecodingContainer {
        try FillingSingleValueContainer(container: decoder.singleValueContainer(), decoder: self)
    }
}

/// Keyed container whose strings are filled.
private struct FillingKeyedContainer<Key: CodingKey> {
    /// Container whose strings are filled.
    let container: KeyedDecodingContainer<Key>

    /// Values of the placeholders, by the name of their variable.
    let variables: [String: String]
}

extension FillingKeyedContainer: KeyedDecodingContainerProtocol {
    var allKeys: [Key] {
        container.allKeys
    }

    var codingPath: [any CodingKey] {
        container.codingPath
    }

    func contains(_ key: Key) -> Bool {
        container.contains(key)
    }

    func decode<T: Decodable>(_ type: T.Type, forKey key: Key) throws -> T {
        try FillingDecoder(container.superDecoder(forKey: key), variables: variables).decode(type)
    }

    func decodeNil(forKey key: Key) throws -> Bool {
        try container.decodeNil(forKey: key)
    }

    func nestedContainer<NestedKey: CodingKey>(
        keyedBy type: NestedKey.Type,
        forKey key: Key,
    ) throws -> KeyedDecodingContainer<NestedKey> {
        try KeyedDecodingContainer(FillingKeyedContainer<NestedKey>(
            container: container.nestedContainer(keyedBy: type, forKey: key),
            variables: variables,
        ))
    }

    func nestedUnkeyedContainer(forKey key: Key) throws -> any UnkeyedDecodingContainer {
        try FillingUnkeyedContainer(container: container.nestedUnkeyedContainer(forKey: key), variables: variables)
    }

    func superDecoder() throws -> any Decoder {
        try FillingDecoder(container.superDecoder(), variables: variables)
    }

    func superDecoder(forKey key: Key) throws -> any Decoder {
        try FillingDecoder(container.superDecoder(forKey: key), variables: variables)
    }
}

/// Unkeyed container whose strings are filled.
private struct FillingUnkeyedContainer {
    /// Container whose strings are filled.
    var container: any UnkeyedDecodingContainer

    /// Values of the placeholders, by the name of their variable.
    let variables: [String: String]
}

extension FillingUnkeyedContainer: UnkeyedDecodingContainer {
    var codingPath: [any CodingKey] {
        container.codingPath
    }

    var count: Int? {
        container.count
    }

    var currentIndex: Int {
        container.currentIndex
    }

    var isAtEnd: Bool {
        container.isAtEnd
    }

    mutating func decode<T: Decodable>(_ type: T.Type) throws -> T {
        // The container stays at a value that fails to decode, so that it can be tried as another type.
        var container = container
        let value = try FillingDecoder(container.superDecoder(), variables: variables).decode(type)
        self.container = container
        return value
    }

    mutating func decodeNil() throws -> Bool {
        try container.decodeNil()
    }

    mutating func nestedContainer<NestedKey: CodingKey>(
        keyedBy type: NestedKey.Type,
    ) throws -> KeyedDecodingContainer<NestedKey> {
        try KeyedDecodingContainer(FillingKeyedContainer(
            container: container.nestedContainer(keyedBy: type),
            variables: variables,
        ))
    }

    mutating func nestedUnkeyedContainer() throws -> any UnkeyedDecodingContainer {
        try Self(container: container.nestedUnkeyedContainer(), variables: variables)
    }

    mutating func superDecoder() throws -> any Decoder {
        try FillingDecoder(container.superDecoder(), variables: variables)
    }
}

/// Container of a single value whose strings are filled.
private struct FillingSingleValueContainer {
    /// Container of the value before its strings are filled.
    let container: any SingleValueDecodingContainer

    /// Decoder that fills the strings of the value.
    let decoder: FillingDecoder
}

extension FillingSingleValueContainer: SingleValueDecodingContainer {
    var codingPath: [any CodingKey] {
        container.codingPath
    }

    func decode<T: Decodable>(_ type: T.Type) throws -> T {
        try decoder.decode(type)
    }

    func decodeNil() -> Bool {
        container.decodeNil()
    }
}
