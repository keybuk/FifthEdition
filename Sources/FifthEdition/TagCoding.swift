//
//  TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/13/26.
//

import Foundation

/// Configuration for coding a type using its tag.
public enum TagCodingConfiguration: Sendable {
    /// Code the value as its tag in the 5etools data.
    case tag
}

/// Protocol for enumerated types that have an alternative tag value when coded.
///
/// For example `Damage.acid` might be encoded as either "acid" or "A".
///
/// Conforming types gain an implementation of ``CodableWithConfiguration`` that codes the tag, leaving any
/// ``Codable`` conformance of the type itself untouched.
///
/// ```swift
/// extension Damage: TagCoding {
///     public static let tags: [(Damage, String)] = [
///         (.acid, "A"),
///         ...
///     ]
/// }
/// ```
///
/// Decoding:
/// ```swift
/// let container = try decoder.container(keyedBy: CodingKeys.self)
/// damage = try container.decode(Damage.self, forKey: .damage, configuration: .tag)
/// damageDealt = try container.decodeIfPresent(Set<Damage>.self, forKey: .damageDealt, configuration: .tag) ?? []
/// ```
///
/// Encoding:
/// ```swift
/// var container = encoder.container(keyedBy: CodingKeys.self)
/// try container.encode(damage, forKey: .damage, configuration: .tag)
/// try container.encodeIfPresent(damageDealt, forKey: .damageDealt, configuration: .tag)
/// ```
public protocol TagCoding: CodableWithConfiguration, Equatable
    where DecodingConfiguration == TagCodingConfiguration,
    EncodingConfiguration == TagCodingConfiguration
{
    associatedtype Tag: Codable, Equatable

    /// Maps each value to its tag.
    static var tags: [(Self, Tag)] { get }
}

extension TagCoding {
    /// Returns the value for a tag.
    /// - Parameter tag: Tag from the data.
    /// - Returns: Value the tag stands for, or `nil` if the tag is not known.
    static func value(for tag: Tag) -> Self? {
        tags.first { $0.1 == tag }?.0
    }

    /// Returns the tag for a value.
    /// - Parameter value: Value to code.
    /// - Returns: Tag that stands for the value, or `nil` if the value has none.
    static func tag(for value: Self) -> Tag? {
        tags.first { $0.0 == value }?.1
    }
}

public extension TagCoding {
    init(from decoder: any Decoder, configuration _: TagCodingConfiguration) throws {
        let container = try decoder.singleValueContainer()
        let tag = try container.decode(Tag.self)
        guard let value = Self.value(for: tag) else {
            throw DecodingError.dataCorruptedError(in: container,
                                                   debugDescription: "Unknown tag: \(tag)")
        }

        self = value
    }

    func encode(to encoder: any Encoder, configuration _: TagCodingConfiguration) throws {
        var container = encoder.singleValueContainer()
        guard let tag = Self.tag(for: self) else {
            throw EncodingError.invalidValue(self,
                                             EncodingError.Context(codingPath: container.codingPath,
                                                                   debugDescription: "No tag for value: \(self)"))
        }

        try container.encode(tag)
    }
}
