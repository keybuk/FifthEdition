//
//  SubclassFeature+Identifier.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

public extension SubclassFeature {
    /// Identifier of a subclass feature, combining its name, subclass, level, and source.
    ///
    /// Several subclasses may give features that share a name. Case is not significant, so
    /// `frenzy|barbarian|xphb|berserker|xphb|3` identifies the same feature as
    /// `Frenzy|Barbarian|XPHB|Berserker|XPHB|3`.
    ///
    /// ## Format
    /// An identifier is parsed from the name of the feature, the name and source of its class, the short name and
    /// source of its subclass, its level, and its own source, separated by `|`. The source of the class, and that of
    /// the subclass, is `PHB` when it is left empty, and that of the feature is the source of the subclass when it is
    /// left out or empty. Homebrew may follow them with a name to display, which is ignored:
    /// ```swift
    /// // From XPHB, as are its class and subclass
    /// SubclassFeature.Identifier(string: "Frenzy|Barbarian|XPHB|Berserker|XPHB|3")
    ///
    /// // From PHB, as are its class and subclass
    /// SubclassFeature.Identifier(string: "Frenzy|Barbarian||Berserker||3")
    ///
    /// // From TCE, for the class and subclass from PHB
    /// SubclassFeature.Identifier(string: "Blessed Strikes|Cleric||Knowledge||8|TCE")
    /// ```
    @MemberwiseInit(.public)
    struct Identifier: Sendable {
        /// Name of the feature.
        @Init(label: "_")
        public var name: String

        /// Subclass that gives the feature.
        public var subclass: Subclass.Identifier

        /// Level at which a character of the subclass gains the feature.
        public var level: Int

        /// Source identifier the feature comes from.
        public var source: String
    }
}

public extension SubclassFeature {
    /// Identifier of the feature, which no other subclass feature has.
    var identifier: Identifier {
        Identifier(name, subclass: subclass, level: level, source: source)
    }
}

public extension SubclassFeature.Identifier {
    /// Initialize from a string in the format of an identifier.
    /// - Parameter string: Name, class name, class source, subclass short name, subclass source, level, and source
    ///   separated by `|`.
    init?(string: String) {
        let parts = string.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
        guard (6...8).contains(parts.count),
              !parts[0].isEmpty,
              !parts[1].isEmpty,
              !parts[3].isEmpty,
              let level = Int(parts[5])
        else { return nil }

        name = parts[0]
        subclass = Subclass.Identifier(
            parts[3],
            characterClass: UID(parts[1], source: !parts[2].isEmpty ? parts[2] : "PHB"),
            source: !parts[4].isEmpty ? parts[4] : "PHB",
        )
        self.level = level
        source = if parts.count > 6, !parts[6].isEmpty { parts[6] } else { subclass.source }
    }

    /// Returns the identifier in its string format, leaving out the sources that it has by default.
    var string: String {
        let characterClass = subclass.characterClass
        let classSource = characterClass.source != "PHB" ? characterClass.source : ""
        let subclassSource = subclass.source != "PHB" ? subclass.source : ""
        let string = "\(name)|\(characterClass.name)|\(classSource)|\(subclass.shortName)|\(subclassSource)"
            + "|\(String(level))"
        return if source != subclass.source { "\(string)|\(source)" } else { string }
    }
}

extension SubclassFeature.Identifier: ExpressibleByStringLiteral {
    /// Initialize from a string literal by parsing as a string.
    public init(stringLiteral value: String) {
        guard let identifier = Self(string: value) else {
            fatalError("String literal must be the identifier of a subclass feature")
        }
        self = identifier
    }
}

extension SubclassFeature.Identifier: Equatable {
    /// Returns whether two identifiers are equal, without regard to case.
    public static func == (lhs: Self, rhs: Self) -> Bool {
        // Deliberately compares names and sources without case, since it is not significant.
        lhs.uid == rhs.uid && lhs.subclass == rhs.subclass && lhs.level == rhs.level
    }
}

extension SubclassFeature.Identifier: Hashable {
    /// Hashes the identifier, without regard to case.
    public func hash(into hasher: inout Hasher) {
        // Deliberately hashes names and sources without case, to match equality.
        hasher.combine(uid)
        hasher.combine(subclass)
        hasher.combine(level)
    }
}

extension SubclassFeature.Identifier: ContentIdentifier {
    /// Name and source that are part of the identifier.
    public var uid: UID {
        UID(name, source: source)
    }
}
