//
//  CopyTestHelpers.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition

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
