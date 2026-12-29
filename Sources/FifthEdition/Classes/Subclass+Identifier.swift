//
//  Subclass+Identifier.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

public extension Subclass {
    /// Identifier of a subclass, combining its short name, class, and source.
    ///
    /// Several classes may have subclasses that share a name and source. Case is not significant, so
    /// `berserker|barbarian|xphb|xphb` identifies the same subclass as `Berserker|Barbarian|XPHB|XPHB`.
    ///
    /// ## Format
    /// An identifier is parsed from the short name of the subclass, the name and source of its class, and its own
    /// source, separated by `|`. Each source is `PHB` when it is left out or empty:
    /// ```swift
    /// Subclass.Identifier(string: "Berserker|Barbarian|XPHB|XPHB")  // From XPHB, for the class from XPHB
    /// Subclass.Identifier(string: "Zealot|Barbarian||XGE")          // From XGE, for the class from PHB
    /// Subclass.Identifier(string: "Berserker|Barbarian")            // Both from PHB
    /// ```
    @MemberwiseInit(.public)
    struct Identifier: Sendable {
        /// Short name of the subclass.
        @Init(label: "_")
        public var shortName: String

        /// Class that the subclass belongs to.
        public var characterClass: UID

        /// Source identifier the subclass comes from.
        public var source: String
    }
}

public extension Subclass {
    /// Identifier of the subclass, which no other subclass has.
    var identifier: Identifier {
        Identifier(shortName, characterClass: characterClass, source: source)
    }
}

public extension Subclass.Identifier {
    /// Initialize from a string in the format of an identifier.
    /// - Parameter string: Short name, class name, class source, and source separated by `|`.
    init?(string: String) {
        let parts = string.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
        guard (2...4).contains(parts.count), !parts[0].isEmpty, !parts[1].isEmpty else { return nil }

        shortName = parts[0]
        let classSource = if parts.count > 2, !parts[2].isEmpty { parts[2] } else { "PHB" }
        characterClass = UID(parts[1], source: classSource)
        source = if parts.count > 3, !parts[3].isEmpty { parts[3] } else { "PHB" }
    }

    /// Returns the identifier in its string format, leaving out the sources that it has by default.
    var string: String {
        let classSource = characterClass.source != "PHB" ? characterClass.source : ""
        return switch (classSource, source) {
        case ("", "PHB"): "\(shortName)|\(characterClass.name)"
        case (_, "PHB"): "\(shortName)|\(characterClass.name)|\(classSource)"
        default: "\(shortName)|\(characterClass.name)|\(classSource)|\(source)"
        }
    }
}

extension Subclass.Identifier: ExpressibleByStringLiteral {
    /// Initialize from a string literal by parsing as a string.
    public init(stringLiteral value: String) {
        guard let identifier = Self(string: value) else {
            fatalError("String literal must be the identifier of a subclass")
        }
        self = identifier
    }
}

extension Subclass.Identifier: Equatable {
    /// Returns whether two identifiers are equal, without regard to case.
    public static func == (lhs: Self, rhs: Self) -> Bool {
        // Deliberately compares names and sources without case, since it is not significant.
        lhs.uid == rhs.uid && lhs.characterClass == rhs.characterClass
    }
}

extension Subclass.Identifier: Hashable {
    /// Hashes the identifier, without regard to case.
    public func hash(into hasher: inout Hasher) {
        // Deliberately hashes names and sources without case, to match equality.
        hasher.combine(uid)
        hasher.combine(characterClass)
    }
}

extension Subclass.Identifier: ContentIdentifier {
    /// Short name and source that are part of the identifier.
    public var uid: UID {
        UID(shortName, source: source)
    }
}
