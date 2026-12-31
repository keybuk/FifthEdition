//
//  Subspecies+Identifier.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import MemberwiseInit

public extension Subspecies {
    /// Identifier of a subspecies, combining its name, species, and source.
    ///
    /// Several species may have subspecies that share a name and source, such as the Mark of Finding of humans and that
    /// of half-orcs. Case is not significant, so `hill|dwarf|phb|phb` identifies the same subspecies as
    /// `Hill|Dwarf|PHB|PHB`.
    ///
    /// ## Format
    /// An identifier is parsed from the name of the subspecies, the name and source of its species, and its own source,
    /// separated by `|`:
    /// ```swift
    /// Subspecies.Identifier(string: "Hill|Dwarf|PHB|PHB")             // From PHB, for the species from PHB
    /// Subspecies.Identifier(string: "Mark of Warding|Dwarf|PHB|ERLW")  // From ERLW, for the species from PHB
    /// ```
    @MemberwiseInit(.public)
    struct Identifier: Sendable {
        /// Name of the subspecies, which is that of its species when it has none of its own.
        @Init(label: "_")
        public var name: String

        /// Species that this is a subspecies of.
        public var species: UID

        /// Source identifier the subspecies comes from.
        public var source: String
    }
}

public extension Subspecies {
    /// Identifier of the subspecies, which no other subspecies has.
    var identifier: Identifier {
        Identifier(name, species: species, source: source)
    }
}

extension Subspecies.Identifier {
    /// Name of the species with the subspecies, such as "Elf (High)", or that of the species when the subspecies has no
    /// name of its own.
    var mergedName: String {
        guard name != species.name else { return name }

        // The name of the species may have parentheses already, as in "Elf (Zendikar)".
        return if species.name.hasSuffix(")") {
            "\(species.name.dropLast()); \(name))"
        } else {
            "\(species.name) (\(name))"
        }
    }

    /// Identifiers to find the fluff of the subspecies by, in order of preference.
    ///
    /// The books' fluff is under the name of the species with the subspecies, and some homebrew's under that of the
    /// subspecies alone.
    var fluffIdentifiers: [FluffIdentifier] {
        let names = if name != species.name { [mergedName, name] } else { [name] }
        return names.map { FluffIdentifier($0, source: source) }
    }
}

public extension Subspecies.Identifier {
    /// Initialize from a string in the format of an identifier.
    /// - Parameter string: Name, species name, species source, and source separated by `|`.
    init?(string: String) {
        let parts = string.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
        guard parts.count == 4, !parts.contains("") else { return nil }

        self.init(parts[0], species: UID(parts[1], source: parts[2]), source: parts[3])
    }

    /// Returns the identifier in its string format, with the names and sources as written.
    ///
    /// Equal identifiers may have strings that differ in case, so change the case of the string to use it as a key.
    var string: String {
        "\(name)|\(species.string)|\(source)"
    }
}

extension Subspecies.Identifier: ExpressibleByStringLiteral {
    /// Initialize from a string literal by parsing as a string.
    public init(stringLiteral value: String) {
        guard let identifier = Self(string: value) else {
            fatalError("String literal must be the identifier of a subspecies")
        }
        self = identifier
    }
}

extension Subspecies.Identifier: Equatable {
    /// Returns whether two identifiers are equal, without regard to case.
    public static func == (lhs: Self, rhs: Self) -> Bool {
        // Deliberately compares names and sources without case, since it is not significant.
        lhs.uid == rhs.uid && lhs.species == rhs.species
    }
}

extension Subspecies.Identifier: Hashable {
    /// Hashes the identifier, without regard to case.
    public func hash(into hasher: inout Hasher) {
        // Deliberately hashes names and sources without case, to match equality.
        hasher.combine(uid)
        hasher.combine(species)
    }
}

extension Subspecies.Identifier: ContentIdentifier {
    /// Name and source that are part of the identifier.
    public var uid: UID {
        UID(name, source: source)
    }
}
