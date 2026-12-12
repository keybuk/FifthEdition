//
//  Coding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation

/// Extend Set to support decoding elements with a configuration.
extension Set: @retroactive DecodableWithConfiguration
    where Element: DecodableWithConfiguration
{
    public init(from decoder: any Decoder, configuration: Element.DecodingConfiguration) throws {
        try self.init(Array(from: decoder, configuration: configuration))
    }
}

/// Extend Set to support encoding elements with a configuration.
extension Set: @retroactive EncodableWithConfiguration
    where Element: EncodableWithConfiguration
{
    public func encode(to encoder: any Encoder, configuration: Element.EncodingConfiguration) throws {
        try Array(self).encode(to: encoder, configuration: configuration)
    }
}

/// Protocol for alternate value coding.
///
/// Wraps an underlying type ``Value`` so that conforming types can implement custom ``Decodable`` and ``Encodable``
/// implementations on ``value``.
///
/// ```swift
/// struct ValueCoding: Codable, CodingValue {
///     var value: Value
///
///     init(_ value: Value) { self.value = value }
///
///     init(from decoder: any Decoder) throws { ... }
///     func encode(to encoder: any Encoder) throws { ... }
/// }
/// ```
///
/// Decoding:
/// ```swift
/// let container = try decoder.container(keyedBy: CodingKeys.self)
/// value = try container.decode(ValueCoding.self, forKey: .value).value
/// optionalValue = try container.decodeIfPresent(ValueCoding.self, forKey: .optionalValue)?.value
/// ```
///
/// Encoding:
/// ```swift
/// var container = encoder.container(keyedBy: CodingKeys.self)
/// try container.encode(ValueCoding(value), forKey: .value)
/// try container.encodeIfPresent(ValueCoding(optionalValue), forKey: .optionalValue)
/// ```
protocol CodingValue {
    associatedtype Value

    var value: Value { get set }

    init(_ value: Value)
    init?(_ value: Value?)
}

extension CodingValue {
    init?(_ value: Value?) {
        guard let value else { return nil }
        self.init(value)
    }
}

/// A type that can be used as a key for encoding and decoding any container.
///
/// This can be used in place of the usual ``CodingKeys`` enumeration when the set of key names is only known at
/// runtime, or derived entirely from the source data.
///
/// ```swift
/// typealias CodingKeys = DynamicCodingKey
/// ```
///
/// Use the type to access the container, and use the type's initializer to obtain a key for any string. This can be
/// particularly powerful when combined with the container's ``allKeys`` property.
///
/// When decoding:
/// ```swift
/// let container = try decoder.container(keyedBy: CodingKeys.self)
/// value = try container.decode(Value.self, forKey: CodingKeys("any key"))
/// ```
///
/// When encoding:
/// ```swift
/// var container = encoder.container(keyedBy: CodingKeys.self)
/// try container.encode(value, forKey: CodingKeys("any key"))
/// ```
struct DynamicCodingKey: CodingKey {
    var stringValue: String
    var intValue: Int? {
        nil
    }

    init(stringValue: String) {
        self.stringValue = stringValue
    }

    /// Creates a new instance from the given string.
    /// - Parameter stringValue: The string value of the desired key.
    init(_ stringValue: String) {
        self.stringValue = stringValue
    }

    init?(intValue _: Int) {
        nil
    }
}
