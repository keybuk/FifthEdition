//
//  Object.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Object that can be damaged or put to use, such as a siege weapon.
///
/// An object has the values of a creature that an object needs: how hard it is to hit, and how much damage it takes.
///
/// ## Parsing
/// The collection of objects in the 5etools data is obtained by parsing ``Objects`` and iterating the
/// ``Objects/objects`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Object: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the object.
    public var name: String

    /// Whether the object is a character of an adventure.
    public var isNPC: Bool = false

    // MARK: Source

    /// Source identifier this object comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this object is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this object is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this object is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this object is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Where the object is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Object that this is a copy of.
    ///
    /// Set when the object is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// What kind of object it is.
    public var type: ObjectType

    /// Types of creature that the object is as well, for one that is alive.
    public var creatureType: CreatureTypes?

    /// Sizes that the object may have.
    public var size: Sizes = []

    /// How hard the object is to hit.
    public var armorClass: ArmorClass?

    /// Damage that the object takes before it is destroyed.
    public var hitPoints: HitPoints?

    /// Speeds of an object that moves.
    public var speeds: Speeds?

    /// Ability scores, of an object that has any.
    public var abilities: [Ability: AbilityScore] = [:]

    /// Senses, of an object that has any.
    public var senses: Set<SenseRange> = []

    /// Types of damage that the object is vulnerable to.
    public var damageVulnerabilities: Set<Susceptible> = []

    /// Types of damage that the object resists.
    public var damageResistances: Set<Susceptible> = []

    /// Types of damage that the object is immune to.
    public var damageImmunities: Set<Susceptible> = []

    /// Conditions that the object is immune to.
    public var conditionImmunities: Set<Susceptible> = []

    // MARK: Entry

    /// Description of the object.
    public var entries: [Entry] = []

    /// Actions that a creature can take with the object, such as firing a siege weapon.
    public var actionEntries: [Entry] = []

    // MARK: Media

    /// Whether the object has a token image.
    public var hasToken: Bool = false

    /// Token image creator.
    public var tokenCredit: String?

    /// Whether token image is custom or otherwise unofficial.
    public var isTokenCustom: Bool = false

    /// Object whose token image this object uses.
    public var token: CreatureToken?

    /// Token image, as a path or URL.
    ///
    /// For homebrew use only.
    public var tokenHref: MediaHref?

    /// Three-dimensional model of the token, as a path or URL.
    ///
    /// For homebrew use only.
    public var tokenHref3D: MediaHref?

    /// Scale applied to token in Foundry.
    public var foundryTokenScale: Float?

    /// Alternative artwork for the object's token.
    public var art: [ArtItem] = []

    /// Whether there is lore about the object.
    public var hasFluff: Bool = false

    /// Whether there are images of the object.
    public var hasFluffImages: Bool = false
}

extension Object: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .object
}

extension Object: EditionStoring {}

extension Object: FluffProviding {
    /// Kind of content that the fluff of an object is.
    public static let fluffEntity: Entity = .objectFluff
}

extension Object: TokenProviding {
    /// Relative path, within the 5etools image archive, of the directory with the tokens of objects.
    public static let tokenDirectory: String = "objects/tokens"
}
