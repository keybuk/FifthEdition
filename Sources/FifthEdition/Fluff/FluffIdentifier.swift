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
