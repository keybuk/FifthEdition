//
//  Type.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/26/26.
//

import RawRepresentableOptions

/// The nine alignments.
///
/// A creature’s alignment broadly describes its ethical attitudes and ideals. Alignment is a combination of two
/// factors: one identifies morality (good, evil, or neutral), and the other describes attitudes toward order (lawful,
/// chaotic, or neutral).
public enum Alignment: String, CaseIterable, Sendable {
    case lawfulGood = "lawful good"
    case lawfulNeutral = "lawful neutral"
    case lawfulEvil = "lawful evil"
    case neutralGood = "neutral good"
    case neutral
    case neutralEvil = "neutral evil"
    case chaoticGood = "chaotic good"
    case chaoticNeutral = "chaotic neutral"
    case chaoticEvil = "chaotic evil"
}

extension Alignment: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}

public extension Set<Alignment> {
    static let lawfulGood: Self = [.lawfulGood]
    static let lawfulNeutral: Self = [.lawfulNeutral]
    static let lawfulEvil: Self = [.lawfulEvil]
    static let neutralGood: Self = [.neutralGood]
    static let neutral: Self = [.neutral]
    static let neutralEvil: Self = [.neutralEvil]
    static let chaoticGood: Self = [.chaoticGood]
    static let chaoticNeutral: Self = [.chaoticNeutral]
    static let chaoticEvil: Self = [.chaoticEvil]

    /// Unaligned.
    static let unaligned: Self = []

    /// Any alignment.
    static let any = Self(Element.allCases)

    /// Any lawful alignment.
    static let anyLawful: Self = [.lawfulGood, .lawfulNeutral, .lawfulEvil]

    /// Any non-lawful alignment.
    static let anyNonLawful: Self = .any.subtracting(.anyLawful)

    /// Any alignment neutral on order.
    static let anyNeutralOrder: Self = [.neutralGood, .neutral, .neutralEvil]

    /// Any chaotic alignment.
    static let anyChaotic: Self = [.chaoticGood, .chaoticNeutral, .chaoticEvil]

    /// Any non-chaotic alignment.
    static let anyNonChaotic: Self = .any.subtracting(.anyChaotic)

    /// Any good alignment.
    static let anyGood: Self = [.lawfulGood, .neutralGood, .chaoticGood]

    /// Any non-good alignment.
    static let anyNonGood: Self = .any.subtracting(.anyGood)

    /// Any alignment neutral on morarily.
    static let anyNeutralMorality: Self = [.lawfulNeutral, .neutral, .chaoticNeutral]

    /// Any evil alignment.
    static let anyEvil: Self = [.lawfulEvil, .neutralEvil, .chaoticEvil]

    /// Any non-evil alignment.
    static let anyNonEvil: Self = .any.subtracting(.anyEvil)

    /// Any neutral alignment.
    static let anyNeutral: Self = .anyNeutralMorality.union(Self.anyNeutralOrder)
}

/// Type of creature.
///
/// Each creature has a type. Certain spells, magic items, class features, and other effects in the game interact in
/// special ways with creatures of a particular type.
@RawRepresentableOptions
public struct CreatureType: CaseIterable, Codable, Equatable, Hashable, Sendable {
    private enum Options: String {
        /// Utterly alien beings, such as aboleths and mind flayers.
        case aberration

        /// Ordinary animals, and giant versions of them.
        case beast

        /// Creatures native to the Upper Planes, such as angels.
        case celestial

        /// Creatures that are made, not born, such as golems.
        case construct

        /// Dragons and their kin, such as wyverns.
        case dragon

        /// Creatures native to the Elemental Planes.
        case elemental

        /// Magical creatures tied to nature and the Feywild.
        case fey

        /// Creatures native to the Lower Planes, such as demons and devils.
        case fiend

        /// Towering humanlike creatures, such as giants and ogres.
        case giant

        /// People of the world, such as humans, elves and dwarves.
        case humanoid

        /// Unnatural creatures that fit no other type.
        case monstrosity

        /// Gelatinous creatures with no fixed shape.
        case ooze

        /// Plant and fungal creatures.
        case plant

        /// Creatures that have died and yet still act, such as zombies and vampires.
        case undead

        /// Vehicles.
        case vehicle

        /// Special type.
        case special
    }
}

/// Age of Dragon.
@RawRepresentableOptions
public struct DragonAge: CaseIterable, Codable, Equatable, Hashable, Sendable {
    enum Options: String {
        /// Young dragon.
        case young

        /// Adult dragon.
        case adult

        /// Wyrmling, the youngest age of dragon.
        case wyrmling

        /// Greatwyrm, older and more powerful than an ancient dragon.
        case greatwyrm

        /// Ancient dragon.
        case ancient

        /// Aspect of a dragon god.
        case aspect
    }
}

/// Color of Dragon.
@RawRepresentableOptions
public struct DragonColor: CaseIterable, Codable, Equatable, Hashable, Sendable {
    enum Options: String {
        /// Black chromatic dragon.
        case black

        /// Blue chromatic dragon.
        case blue

        /// Green chromatic dragon.
        case green

        /// Red chromatic dragon.
        case red

        /// White chromatic dragon.
        case white

        /// Brass metallic dragon.
        case brass

        /// Bronze metallic dragon.
        case bronze

        /// Copper metallic dragon.
        case copper

        /// Gold metallic dragon.
        case gold

        /// Silver metallic dragon.
        case silver

        /// Deep dragon, found in the Underdark.
        case deep

        /// Draconic spirit.
        case spirit
    }
}

/// Type of sidekick.
@RawRepresentableOptions
public struct SidekickType: CaseIterable, Codable, Equatable, Hashable, Sendable {
    private enum Options: String {
        /// Sidekick of the Expert class.
        case expert

        /// Sidekick of the Spellcaster class.
        case spellcaster

        /// Sidekick of the Warrior class.
        case warrior
    }
}

/// Creature size.
///
/// A creature's size determines the area on a map that it effectively controls in combat and the area it needs to fight
/// effectively.
public enum Size: String, CaseIterable, Sendable {
    case fine
    case diminutive
    case tiny
    case small
    case medium
    case large
    case huge
    case gargantuan
    case colossal
    case varies
}

extension Size: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}

/// Tag conveying further information about a creature type.
///
/// For convenience,. ``init(stringLiteral:)`` permits ``Tag`` values to be specified as string literals.
public struct Tag: Equatable, Hashable, Sendable {
    /// Tag.
    public var tag: String

    /// Prefix to display before ``tag``.
    public var prefix: String?

    /// Whether ``prefix`` should be hidden.
    ///
    /// When `true`, ``prefix`` is only used for searching and filtering.
    public var isPrefixHidden: Bool = false

    /// Initialize a tag.
    public init(_ tag: String) {
        self.tag = tag
    }

    /// Initialize a tag with a prefix.
    /// - Parameters:
    ///   - tag: Tag.
    ///   - prefix: Prefix to display before ``tag``.
    ///   - isHidden: Whether ``prefix`` should be hidden.
    public init(_ tag: String, prefix: String, isHidden: Bool = false) {
        self.tag = tag
        self.prefix = prefix
        isPrefixHidden = isHidden
    }
}

extension Tag: ExpressibleByStringLiteral {
    /// Initialize ``tag`` from a string literal.
    public init(stringLiteral value: String) {
        self.init(value)
    }
}

extension Tag: Comparable {
    public static func < (lhs: Tag, rhs: Tag) -> Bool {
        if (lhs.prefix ?? lhs.tag) != (rhs.prefix ?? rhs.tag) {
            (lhs.prefix ?? lhs.tag) < (rhs.prefix ?? rhs.tag)
        } else if lhs.tag != rhs.tag {
            lhs.tag < rhs.tag
        } else if lhs.prefix != rhs.prefix {
            lhs.prefix == nil
        } else {
            !lhs.isPrefixHidden && rhs.isPrefixHidden
        }
    }
}
