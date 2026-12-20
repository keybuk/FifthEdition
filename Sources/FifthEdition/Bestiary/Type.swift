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
    /// Does the right thing as expected by society.
    case lawfulGood = "lawful good"

    /// Acts in accordance with law, tradition, or personal codes.
    case lawfulNeutral = "lawful neutral"

    /// Methodically takes what it wants within the limits of a code of tradition, loyalty, or order.
    case lawfulEvil = "lawful evil"

    /// Does the best it can, working to help others according to their needs.
    case neutralGood = "neutral good"

    /// Prefers to avoid moral questions and doesn't take sides.
    case neutral

    /// Does whatever it can get away with, without compassion or qualms.
    case neutralEvil = "neutral evil"

    /// Acts as its conscience directs, with little regard for what others expect.
    case chaoticGood = "chaotic good"

    /// Follows its whims, valuing its personal freedom above all else.
    case chaoticNeutral = "chaotic neutral"

    /// Acts with arbitrary violence, spurred by hatred or bloodlust.
    case chaoticEvil = "chaotic evil"
}

extension Alignment: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}

public extension Set<Alignment> {
    /// Lawful good.
    static let lawfulGood: Self = [.lawfulGood]

    /// Lawful neutral.
    static let lawfulNeutral: Self = [.lawfulNeutral]

    /// Lawful evil.
    static let lawfulEvil: Self = [.lawfulEvil]

    /// Neutral good.
    static let neutralGood: Self = [.neutralGood]

    /// Neutral.
    static let neutral: Self = [.neutral]

    /// Neutral evil.
    static let neutralEvil: Self = [.neutralEvil]

    /// Chaotic good.
    static let chaoticGood: Self = [.chaoticGood]

    /// Chaotic neutral.
    static let chaoticNeutral: Self = [.chaoticNeutral]

    /// Chaotic evil.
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

    /// Any alignment neutral on morality.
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
    /// Utterly alien beings, such as aboleths and mind flayers.
    public static var aberration: Self

    /// Ordinary animals, and giant versions of them.
    public static var beast: Self

    /// Creatures native to the Upper Planes, such as angels.
    public static var celestial: Self

    /// Creatures that are made, not born, such as golems.
    public static var construct: Self

    /// Dragons and their kin, such as wyverns.
    public static var dragon: Self

    /// Creatures native to the Elemental Planes.
    public static var elemental: Self

    /// Magical creatures tied to nature and the Feywild.
    public static var fey: Self

    /// Creatures native to the Lower Planes, such as demons and devils.
    public static var fiend: Self

    /// Towering humanlike creatures, such as giants and ogres.
    public static var giant: Self

    /// People of the world, such as humans, elves and dwarves.
    public static var humanoid: Self

    /// Unnatural creatures that fit no other type.
    public static var monstrosity: Self

    /// Gelatinous creatures with no fixed shape.
    public static var ooze: Self

    /// Plant and fungal creatures.
    public static var plant: Self

    /// Creatures that have died and yet still act, such as zombies and vampires.
    public static var undead: Self

    /// Vehicles.
    public static var vehicle: Self

    /// Special type.
    public static var special: Self
}

/// Age of Dragon.
@RawRepresentableOptions
public struct DragonAge: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Young dragon.
    public static var young: Self

    /// Adult dragon.
    public static var adult: Self

    /// Wyrmling, the youngest age of dragon.
    public static var wyrmling: Self

    /// Greatwyrm, older and more powerful than an ancient dragon.
    public static var greatwyrm: Self

    /// Ancient dragon.
    public static var ancient: Self

    /// Aspect of a dragon god.
    public static var aspect: Self
}

/// Color of Dragon.
@RawRepresentableOptions
public struct DragonColor: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Black chromatic dragon.
    public static var black: Self

    /// Blue chromatic dragon.
    public static var blue: Self

    /// Green chromatic dragon.
    public static var green: Self

    /// Red chromatic dragon.
    public static var red: Self

    /// White chromatic dragon.
    public static var white: Self

    /// Brass metallic dragon.
    public static var brass: Self

    /// Bronze metallic dragon.
    public static var bronze: Self

    /// Copper metallic dragon.
    public static var copper: Self

    /// Gold metallic dragon.
    public static var gold: Self

    /// Silver metallic dragon.
    public static var silver: Self

    /// Deep dragon, found in the Underdark.
    public static var deep: Self

    /// Draconic spirit.
    public static var spirit: Self
}

/// Type of sidekick.
@RawRepresentableOptions
public struct SidekickType: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Sidekick of the Expert class.
    public static var expert: Self

    /// Sidekick of the Spellcaster class.
    public static var spellcaster: Self

    /// Sidekick of the Warrior class.
    public static var warrior: Self
}

/// Creature size.
///
/// A creature's size determines the area on a map that it effectively controls in combat and the area it needs to fight
/// effectively.
public enum Size: String, CaseIterable, Sendable {
    /// Fine, a size smaller than Diminutive used by homebrew.
    case fine

    /// Diminutive, a size smaller than Tiny used by homebrew.
    case diminutive

    /// Tiny, occupying a space of 2½ by 2½ feet.
    case tiny

    /// Small, occupying a space of 5 by 5 feet.
    case small

    /// Medium, occupying a space of 5 by 5 feet.
    case medium

    /// Large, occupying a space of 10 by 10 feet.
    case large

    /// Huge, occupying a space of 15 by 15 feet.
    case huge

    /// Gargantuan, occupying a space of 20 by 20 feet or larger.
    case gargantuan

    /// Colossal, a size larger than Gargantuan used by homebrew.
    case colossal

    /// Size varies between individual creatures.
    case varies
}

extension Size: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}

/// Tag conveying further information about a creature type.
///
/// For convenience, ``init(stringLiteral:)`` permits ``Tag`` values to be specified as string literals.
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
