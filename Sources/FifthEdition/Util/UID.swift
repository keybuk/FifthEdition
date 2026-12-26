//
//  UID.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

import MemberwiseInit

/// Identifier of a piece of content, combining its name and source.
///
/// Content refers to other content by UID, written in data files as `name|source`. Case is not significant, so
/// `longsword|phb` identifies the same item as `Longsword|PHB`.
@MemberwiseInit(.public)
public struct UID: Codable, Sendable {
    /// Name of the content.
    @Init(label: "_")
    public var name: String

    /// Source identifier the content comes from.
    public var source: String
}

public extension UID {
    /// Initialize from a string in UID format.
    /// - Parameter string: Name and source separated by `|`.
    init?(string: String) {
        guard let index = string.firstIndex(of: "|") else { return nil }

        name = String(string[..<index])
        source = String(string[string.index(after: index)...])
    }

    /// Returns the UID in its lowercased string format.
    var string: String {
        // Lowercasing of English name and source not localized.
        "\(name.lowercased())|\(source.lowercased())"
    }
}

extension UID: ExpressibleByStringLiteral {
    /// Initialize from a string literal by parsing as a string.
    public init(stringLiteral value: String) {
        guard let uid = Self(string: value) else {
            fatalError("String literal must be a UID")
        }
        self = uid
    }
}

extension UID: Equatable {
    /// Returns whether two identifiers are equal, without regard to case.
    public static func == (lhs: Self, rhs: Self) -> Bool {
        // Deliberately compares the lowercased format, since case is not significant.
        lhs.string == rhs.string
    }
}

extension UID: Hashable {
    /// Hashes the identifier, without regard to case.
    public func hash(into hasher: inout Hasher) {
        // Deliberately hashes the lowercased format, to match equality.
        hasher.combine(string)
    }
}

extension UID: ContentIdentifier {
    /// The identifier itself, which has nothing more to it.
    public var uid: UID {
        self
    }
}
