//
//  Deity+Identifier.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import MemberwiseInit

public extension Deity {
    /// Identifier of a deity, combining its name, pantheon, and source.
    ///
    /// The same source may have deities with one name in several pantheons, such as Tyr in the Norse pantheon and that
    /// of the Forgotten Realms. Case is not significant, so `tyr|norse|phb` identifies the same deity as
    /// `Tyr|Norse|PHB`.
    ///
    /// ## Format
    /// An identifier is parsed from the name, pantheon, and source of the deity, separated by `|`. The pantheon is that
    /// of the Forgotten Realms when it is left out or empty, and the source is `PHB`:
    /// ```swift
    /// Deity.Identifier(string: "Tyr|Norse|PHB")  // Tyr of the Norse pantheon, from PHB
    /// Deity.Identifier(string: "Tyr|Norse")      // The same
    /// Deity.Identifier(string: "Tyr")            // Tyr of the Forgotten Realms, from PHB
    /// ```
    @MemberwiseInit(.public)
    struct Identifier: Decodable, Sendable {
        /// Name of the deity.
        @Init(label: "_")
        public var name: String

        /// Pantheon that the deity belongs to.
        public var pantheon: Pantheon

        /// Source identifier the deity comes from.
        public var source: String
    }
}

public extension Deity {
    /// Identifier of the deity, which no other deity has.
    var identifier: Identifier {
        Identifier(name, pantheon: pantheon, source: source)
    }
}

public extension Deity.Identifier {
    /// Initialize from a string in the format of an identifier.
    /// - Parameter string: Name, pantheon, and source separated by `|`.
    init?(string: String) {
        let parts = string.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
        guard let name = parts.first, !name.isEmpty, parts.count <= 3 else { return nil }

        self.name = name
        pantheon = if parts.count > 1, !parts[1].isEmpty { Pantheon(rawValue: parts[1]) } else { .forgottenRealms }
        source = if parts.count > 2, !parts[2].isEmpty { parts[2] } else { "PHB" }
    }

    /// Returns the identifier in its string format.
    var string: String {
        "\(name)|\(pantheon.rawValue)|\(source)"
    }
}

extension Deity.Identifier: ExpressibleByStringLiteral {
    /// Initialize from a string literal by parsing as a string.
    public init(stringLiteral value: String) {
        guard let identifier = Self(string: value) else {
            fatalError("String literal must be the identifier of a deity")
        }
        self = identifier
    }
}

extension Deity.Identifier: Equatable {
    /// Returns whether two identifiers are equal, without regard to case.
    public static func == (lhs: Self, rhs: Self) -> Bool {
        // Deliberately compares the lowercased format, since case is not significant. English names not localized.
        lhs.string.lowercased() == rhs.string.lowercased()
    }
}

extension Deity.Identifier: Hashable {
    /// Hashes the identifier, without regard to case.
    public func hash(into hasher: inout Hasher) {
        // Deliberately hashes the lowercased format, to match equality.
        hasher.combine(string.lowercased())
    }
}

extension Deity.Identifier: ContentIdentifier {
    /// Name and source that are part of the identifier.
    public var uid: UID {
        UID(name, source: source)
    }
}
