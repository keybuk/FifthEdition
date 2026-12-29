//
//  Source.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/13/26.
//

import MemberwiseInit

/// Source reference.
///
/// For convenience, ``init(stringLiteral:)`` permits ``Citation`` values to be specified as string literals.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Citation: Codable, Equatable, Hashable, Sendable {
    /// Source identifier.
    @Init(label: "_")
    public var source: String

    /// Page number.
    public var page: Page?
}

extension Citation: ExpressibleByStringLiteral {
    /// Initialize ``source`` from a string literal.
    public init(stringLiteral value: String) {
        self.init(value)
    }
}

/// Reference to page or chapter.
///
/// For convenience, ``init(integerLiteral:)`` and ``init(stringLiteral:)`` permit ``Page`` values to be
/// specified as integer and string literals.
public enum Page: Equatable, Hashable, Sendable {
    /// Page number.
    case number(Int)

    /// Page or chapter given as text, such as a Roman numeral.
    case numeral(String)
}

extension Page: ExpressibleByIntegerLiteral, ExpressibleByStringLiteral {
    /// Initialize ``number(_:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .number(value)
    }

    /// Initialize ``numeral(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .numeral(value)
    }
}

extension Page: CustomStringConvertible {
    public var description: String {
        switch self {
        case let .number(number): number.formatted(.number)
        case let .numeral(numeral): numeral
        }
    }
}

extension Page: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.number(lhsNumber), .number(rhsNumber)):
            lhsNumber < rhsNumber
        case let (.numeral(lhsNumeral), .numeral(rhsNumeral)):
            lhsNumeral < rhsNumeral
        case (.numeral, .number): true
        default: false
        }
    }
}

/// Reference in SRD or Basic Rules.
public enum Reference: Equatable, Hashable, Sendable {
    /// Present under the same name.
    case present

    /// Present under the given name.
    case presentAs(String)
}

/// Source that reprints this entity.
///
/// ## Format
/// A reprint is parsed from the name of the entity and its source, separated by `|`. Between them go the name and
/// source of the content that it belongs to, for an entity that needs it, such as a subclass. The name to display may
/// come last:
/// ```swift
/// "Alarm|XPHB" as Reprint                      // Name and source
/// "Priest Acolyte|XMM|Acolyte" as Reprint      // Displayed as "Acolyte"
/// "Berserker|Barbarian|XPHB|XPHB" as Reprint   // Belongs to the Barbarian from XPHB
/// ```
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Reprint: Equatable, Hashable, Sendable {
    /// Name of the entity in the reprinting source.
    public var name: String

    /// Source identifier that reprints the entity.
    public var source: String

    /// Content that the reprint belongs to, such as the class of a subclass.
    public var parent: UID?

    /// Alternate name to use for display.
    public var displayName: String?

    /// Entity type for linking.
    public var entity: Entity?

    /// Edition of reference.
    public var edition: Edition?
}

extension Reprint: ExpressibleByStringLiteral {
    /// Initialize by parsing string literal as UID.
    public init(stringLiteral value: String) {
        self.init(uid: value)
    }

    /// Initialize from a uid.
    /// - Parameters:
    ///   - uid: Name, parent, source, and display name in uid format.
    ///   - entity: Entity type for linking.
    ///   - edition: Edition of reference.
    init(uid: String, entity: Entity? = nil, edition: Edition? = nil) {
        var parts = uid.split(separator: "|", omittingEmptySubsequences: false).map(String.init)

        name = parts.removeFirst()

        // The parent has a name and source of its own, so it is there only when there are at least three more parts.
        if parts.count > 2 {
            parent = UID(parts.removeFirst(), source: parts.removeFirst())
        }

        source = if !parts.isEmpty { parts.removeFirst() } else { "" }
        if let displayName = parts.first, !displayName.isEmpty {
            self.displayName = displayName
        }

        self.entity = entity
        self.edition = edition
    }

    /// Returns the reprint in uid format.
    var uid: String {
        [name, parent?.name, parent?.source, source, displayName]
            .compactMap(\.self)
            .joined(separator: "|")
    }
}
