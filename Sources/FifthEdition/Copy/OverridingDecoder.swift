//
//  OverridingDecoder.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Decoder that has the keys of one decoder, and those of another that the first leaves out.
///
/// The value of a key comes whole from one decoder or the other; those of nested containers aren't combined. A `null`
/// overrides a value too.
struct OverridingDecoder {
    /// Decoder whose keys take the place of those of ``overridden``.
    private let decoder: any Decoder

    /// Decoder for the keys that ``decoder`` leaves out.
    private let overridden: any Decoder

    /// Keys that come from ``overridden``, or `nil` when every key can.
    private let keys: Set<String>?

    /// Creates a decoder that overrides the keys of another.
    /// - Parameters:
    ///   - decoder: Decoder whose keys take the place of those of the other.
    ///   - overridden: Decoder for the keys that `decoder` leaves out.
    ///   - keys: Keys that come from `overridden`, or `nil` when every key can.
    init(_ decoder: any Decoder, overriding overridden: any Decoder, keys: Set<String>? = nil) {
        self.decoder = decoder
        self.overridden = overridden
        self.keys = keys
    }
}

extension OverridingDecoder: Decoder {
    var codingPath: [any CodingKey] {
        decoder.codingPath
    }

    var userInfo: [CodingUserInfoKey: Any] {
        decoder.userInfo
    }

    func container<Key: CodingKey>(keyedBy type: Key.Type) throws -> KeyedDecodingContainer<Key> {
        try KeyedDecodingContainer(OverridingContainer(
            container: decoder.container(keyedBy: type),
            overridden: overridden.container(keyedBy: type),
            keys: keys,
        ))
    }

    func unkeyedContainer() throws -> any UnkeyedDecodingContainer {
        try decoder.unkeyedContainer()
    }

    func singleValueContainer() throws -> any SingleValueDecodingContainer {
        try decoder.singleValueContainer()
    }
}

/// Container that has the keys of one container, and those of another that the first leaves out.
private struct OverridingContainer<Key: CodingKey> {
    /// Container whose keys take the place of those of ``overridden``.
    let container: KeyedDecodingContainer<Key>

    /// Container for the keys that ``container`` leaves out.
    let overridden: KeyedDecodingContainer<Key>

    /// Keys that come from ``overridden``, or `nil` when every key can.
    let keys: Set<String>?

    /// Returns the container that has the value of a key.
    /// - Parameter key: Key to find.
    /// - Returns: The container.
    private func container(for key: Key) -> KeyedDecodingContainer<Key> {
        if container.contains(key) || !isOverridable(key) { container } else { overridden }
    }

    /// Returns whether a key that ``container`` leaves out can come from ``overridden``.
    /// - Parameter key: Key to find.
    /// - Returns: `true` when it can.
    private func isOverridable(_ key: Key) -> Bool {
        keys?.contains(key.stringValue) ?? true
    }
}

extension OverridingContainer: KeyedDecodingContainerProtocol {
    var allKeys: [Key] {
        container.allKeys + overridden.allKeys.filter { !container.contains($0) && isOverridable($0) }
    }

    var codingPath: [any CodingKey] {
        container.codingPath
    }

    func contains(_ key: Key) -> Bool {
        container(for: key).contains(key)
    }

    func decode<T: Decodable>(_ type: T.Type, forKey key: Key) throws -> T {
        try container(for: key).decode(type, forKey: key)
    }

    func decodeNil(forKey key: Key) throws -> Bool {
        try container(for: key).decodeNil(forKey: key)
    }

    func nestedContainer<NestedKey: CodingKey>(
        keyedBy type: NestedKey.Type,
        forKey key: Key,
    ) throws -> KeyedDecodingContainer<NestedKey> {
        try container(for: key).nestedContainer(keyedBy: type, forKey: key)
    }

    func nestedUnkeyedContainer(forKey key: Key) throws -> any UnkeyedDecodingContainer {
        try container(for: key).nestedUnkeyedContainer(forKey: key)
    }

    func superDecoder() throws -> any Decoder {
        try container.superDecoder()
    }

    func superDecoder(forKey key: Key) throws -> any Decoder {
        try container(for: key).superDecoder(forKey: key)
    }
}
