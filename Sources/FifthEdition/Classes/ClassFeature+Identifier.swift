//
//  ClassFeature+Identifier.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

public extension ClassFeature {
    /// Identifier of a class feature, combining its name, class, level, and source.
    ///
    /// A class may give features of one name at several levels, such as an Ability Score Improvement. Case is not
    /// significant, so `rage|barbarian|xphb|1` identifies the same feature as `Rage|Barbarian|XPHB|1`.
    ///
    /// ## Format
    /// An identifier is parsed from the name of the feature, the name and source of its class, its level, and its own
    /// source, separated by `|`. The source of the class is `PHB` when it is left empty, and that of the feature is the
    /// source of the class when it is left out or empty. Homebrew may follow them with a name to display, which is
    /// ignored:
    /// ```swift
    /// ClassFeature.Identifier(string: "Rage|Barbarian|XPHB|1")               // From XPHB, as is its class
    /// ClassFeature.Identifier(string: "Rage|Barbarian||1")                   // From PHB, as is its class
    /// ClassFeature.Identifier(string: "Primal Knowledge|Barbarian||3|TCE")  // From TCE, for the class from PHB
    /// ```
    @MemberwiseInit(.public)
    struct Identifier: Sendable {
        /// Name of the feature.
        @Init(label: "_")
        public var name: String

        /// Class that gives the feature.
        public var characterClass: UID

        /// Level at which a character of the class gains the feature.
        public var level: Int

        /// Source identifier the feature comes from.
        public var source: String
    }
}

public extension ClassFeature {
    /// Identifier of the feature, which no other class feature has.
    var identifier: Identifier {
        Identifier(name, characterClass: characterClass, level: level, source: source)
    }
}

public extension ClassFeature.Identifier {
    /// Initialize from a string in the format of an identifier.
    /// - Parameter string: Name, class name, class source, level, and source separated by `|`.
    init?(string: String) {
        let parts = string.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
        guard (4...6).contains(parts.count), !parts[0].isEmpty, !parts[1].isEmpty, let level = Int(parts[3]) else {
            return nil
        }

        name = parts[0]
        characterClass = UID(parts[1], source: !parts[2].isEmpty ? parts[2] : "PHB")
        self.level = level
        source = if parts.count > 4, !parts[4].isEmpty { parts[4] } else { characterClass.source }
    }

    /// Returns the identifier in its string format, leaving out the sources that it has by default.
    var string: String {
        let classSource = characterClass.source != "PHB" ? characterClass.source : ""
        let string = "\(name)|\(characterClass.name)|\(classSource)|\(String(level))"
        return if source != characterClass.source { "\(string)|\(source)" } else { string }
    }
}

extension ClassFeature.Identifier: ExpressibleByStringLiteral {
    /// Initialize from a string literal by parsing as a string.
    public init(stringLiteral value: String) {
        guard let identifier = Self(string: value) else {
            fatalError("String literal must be the identifier of a class feature")
        }
        self = identifier
    }
}

extension ClassFeature.Identifier: Equatable {
    /// Returns whether two identifiers are equal, without regard to case.
    public static func == (lhs: Self, rhs: Self) -> Bool {
        // Deliberately compares names and sources without case, since it is not significant.
        lhs.uid == rhs.uid && lhs.characterClass == rhs.characterClass && lhs.level == rhs.level
    }
}

extension ClassFeature.Identifier: Hashable {
    /// Hashes the identifier, without regard to case.
    public func hash(into hasher: inout Hasher) {
        // Deliberately hashes names and sources without case, to match equality.
        hasher.combine(uid)
        hasher.combine(characterClass)
        hasher.combine(level)
    }
}

extension ClassFeature.Identifier: ContentIdentifier {
    /// Name and source that are part of the identifier.
    public var uid: UID {
        UID(name, source: source)
    }
}
