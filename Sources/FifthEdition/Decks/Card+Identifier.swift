//
//  Card+Identifier.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

public extension Card {
    /// Identifier of a card, combining its name, set, and source.
    ///
    /// The same source may have cards with one name in several sets. Case is not significant, so
    /// `sun|deck of many things|dmg` identifies the same card as `Sun|Deck of Many Things|DMG`.
    ///
    /// ## Format
    /// An identifier is parsed from the name, set, and source of the card, separated by `|`. The set is `none` when it
    /// is left out or empty, and the source is `DMG`:
    /// ```swift
    /// Card.Identifier(string: "Sun|Deck of Many Things|DMG")  // The Sun of the Deck of Many Things, from DMG
    /// Card.Identifier(string: "Sun|Deck of Many Things")      // The same
    /// ```
    @MemberwiseInit(.public)
    struct Identifier: Codable, Sendable {
        /// Name of the card.
        @Init(label: "_")
        public var name: String

        /// Name of the set that the card belongs to.
        public var set: String

        /// Source identifier the card comes from.
        public var source: String
    }
}

public extension Card {
    /// Identifier of the card, which no other card has.
    var identifier: Identifier {
        Identifier(name, set: set, source: source)
    }
}

public extension Card.Identifier {
    /// Initialize from a string in the format of an identifier.
    /// - Parameter string: Name, set, and source separated by `|`.
    init?(string: String) {
        let parts = string.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
        guard let name = parts.first, !name.isEmpty, parts.count <= 3 else { return nil }

        self.name = name
        set = if parts.count > 1, !parts[1].isEmpty { parts[1] } else { "none" }
        source = if parts.count > 2, !parts[2].isEmpty { parts[2] } else { "DMG" }
    }

    /// Returns the identifier in its string format.
    var string: String {
        "\(name)|\(set)|\(source)"
    }
}

extension Card.Identifier: ExpressibleByStringLiteral {
    /// Initialize from a string literal by parsing as a string.
    public init(stringLiteral value: String) {
        guard let identifier = Self(string: value) else {
            fatalError("String literal must be the identifier of a card")
        }
        self = identifier
    }
}

extension Card.Identifier: Equatable {
    /// Returns whether two identifiers are equal, without regard to case.
    public static func == (lhs: Self, rhs: Self) -> Bool {
        // Deliberately compares the lowercased format, since case is not significant. English names not localized.
        lhs.string.lowercased() == rhs.string.lowercased()
    }
}

extension Card.Identifier: Hashable {
    /// Hashes the identifier, without regard to case.
    public func hash(into hasher: inout Hasher) {
        // Deliberately hashes the lowercased format, to match equality.
        hasher.combine(string.lowercased())
    }
}

extension Card.Identifier: ContentIdentifier {
    /// Name and source that are part of the identifier.
    public var uid: UID {
        UID(name, source: source)
    }
}
