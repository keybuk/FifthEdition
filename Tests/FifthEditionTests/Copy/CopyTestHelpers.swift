//
//  CopyTestHelpers.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
@testable import FifthEdition

/// Item of a list with a name and nothing else, standing in for actions and traits in tests of list changes.
struct NamedItem: Equatable, Hashable, Sendable {
    /// Name of the item.
    var name: String
}

extension NamedItem: Codable {
    init(from decoder: any Decoder) throws {
        name = try decoder.singleValueContainer().decode(String.self)
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(name)
    }
}

extension NamedItem: ExpressibleByStringLiteral {
    /// Initialize a ``NamedItem`` from a string literal.
    /// - Parameter value: Name of the item.
    init(stringLiteral value: String) {
        name = value
    }
}

extension NamedItem: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The item with its name changed.
    /// - Throws: ``CopyError`` when the change can't be made.
    func applying(_ change: TextChange) throws(CopyError) -> Self {
        try Self(name: name.applying(change))
    }
}

extension NamedItem: Named {}

extension NamedItem: TextChangeable {}

/// Content decoded as a copy of the parent that the configuration holds.
private struct Copied<Content: CopyResolvable>: DecodableWithConfiguration {
    /// Copy that was decoded.
    let content: Content

    init(from decoder: any Decoder, configuration parent: Content) throws {
        content = try Content(from: decoder, copying: parent, templates: [:])
    }
}

/// Decodes a copy of content.
/// - Parameters:
///   - json: JSON of the copy.
///   - parent: Content that the copy starts from.
/// - Returns: The copy.
/// - Throws: `DecodingError` when the copy is not valid.
func decodeCopy<Content: CopyResolvable>(json: String, of parent: Content) throws -> Content {
    try JSONDecoder().decode(Copied<Content>.self, from: Data(json.utf8), configuration: parent).content
}
