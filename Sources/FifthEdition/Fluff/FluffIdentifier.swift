//
//  FluffIdentifier.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import MemberwiseInit

/// Identifier that fluff is found by, which is that of the content it is about.
///
/// Most content is identified by its name and source. A subclass is identified by its short name and its class as well,
/// because several classes may have subclasses that share a name and source. Case is not significant.
///
/// ## Format
/// An identifier is parsed from the name and source of the content, separated by `|`. The name and source of what it
/// belongs to, when it has a parent, go between them:
/// ```swift
/// FluffIdentifier(string: "Goblin|MM")
/// FluffIdentifier(string: "Berserker|Barbarian|XPHB|XPHB")  // From XPHB, for the class from XPHB
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct FluffIdentifier: Sendable {
    /// Name of the content, which is the short name of a subclass.
    @Init(label: "_")
    public var name: String

    /// Content that it belongs to, such as the class of a subclass, or `nil` for most content.
    public var parent: UID?

    /// Source identifier the content comes from.
    public var source: String
}

public extension FluffIdentifier {
    /// Initialize from a string in the format of an identifier.
    /// - Parameter string: Name, parent name and parent source for content that has a parent, and source, separated by
    ///   `|`.
    init?(string: String) {
        let parts = string.split(separator: "|", omittingEmptySubsequences: false).map(String.init)
        guard !parts.contains("") else { return nil }

        switch parts.count {
        // Goblin|MM
        case 2: self.init(parts[0], source: parts[1])
        // Berserker|Barbarian|XPHB|XPHB
        case 4: self.init(parts[0], parent: UID(parts[1], source: parts[2]), source: parts[3])
        default: return nil
        }
    }

    /// Returns the identifier in its string format, with the names and sources as written.
    ///
    /// Equal identifiers may have strings that differ in case, so change the case of the string to use it as a key.
    var string: String {
        if let parent {
            "\(name)|\(parent.string)|\(source)"
        } else {
            "\(name)|\(source)"
        }
    }
}

extension FluffIdentifier: ExpressibleByStringLiteral {
    /// Initialize from a string literal by parsing as a string.
    public init(stringLiteral value: String) {
        guard let identifier = Self(string: value) else {
            fatalError("String literal must be the identifier of fluff")
        }
        self = identifier
    }
}

extension FluffIdentifier: Equatable {
    /// Returns whether two identifiers are equal, without regard to case.
    public static func == (lhs: Self, rhs: Self) -> Bool {
        // Deliberately compares names and sources without case, since it is not significant.
        lhs.uid == rhs.uid && lhs.parent == rhs.parent
    }
}

extension FluffIdentifier: Hashable {
    /// Hashes the identifier, without regard to case.
    public func hash(into hasher: inout Hasher) {
        // Deliberately hashes names and sources without case, to match equality.
        hasher.combine(uid)
        hasher.combine(parent)
    }
}

extension FluffIdentifier: ContentIdentifier {
    /// Name and source that are part of the identifier.
    public var uid: UID {
        UID(name, source: source)
    }
}
