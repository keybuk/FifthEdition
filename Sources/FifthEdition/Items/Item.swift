//
//  Item.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Item, such as a weapon, a potion or a wagon.
///
/// ## Parsing
/// The collection of items in the 5etools data is obtained by parsing ``Items`` and iterating the ``Items/items``
/// collection. Groups of items, such as the kinds of ioun stone, are in ``Items/groups``.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Item: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the item.
    public var name: String

    /// Other names the item is known by.
    ///
    /// Used for searching.
    public var alias: Set<String> = []

    /// Names of the groups that the item belongs to, such as `Arcane Focus`.
    public var groups: Set<String> = []

    // MARK: Source

    /// Source identifier.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this item is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this item is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this item is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this item is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Whether this item is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the item comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that add to the item.
    public var additionalSources: Set<Citation> = []

    /// Sources that reference the item.
    public var referenceSources: Set<String> = []

    /// Where the item is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    ///
    /// An item without one can have the magic of either edition.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Item that this is a copy of.
    ///
    /// Set when the item is decoded as a ``Copy`` of its parent. It is encoded along with every property that was taken
    /// from the parent.
    public var copyOf: UID?

    /// Magic variant that made this item from a mundane one, or `nil` when the item is printed in a source.
    ///
    /// ``MagicVariant/item(from:)`` sets this, and the identity of the mundane item as ``Classification/baseItem``. An
    /// item in the data can have a ``Classification/baseItem`` too, but never this.
    public var magicVariant: UID?

    // MARK: Stats

    /// How rare the item is, or `nil` when it isn't given.
    public var rarity: Rarity?

    /// Tier that sorts items by how much they matter to a character, or `nil` when it has none.
    public var tier: Tier?

    /// Whether the item is cursed.
    public var isCursed: Bool = false

    /// Whether the item has a mind of its own.
    public var isSentient: Bool = false

    /// What kind of thing the item is, or `nil` when it isn't given.
    public var classification: Classification?

    /// What a character needs in order to attune to the item, or `nil` when it needs no attunement.
    public var attunement: Attunement?

    /// What the item costs, or `nil` when it has no price.
    public var cost: Cost?

    /// Rarity of the magic items that the item costs as much as, or `nil` when ``cost`` is all there is to say.
    public var costRarity: Rarity?

    /// What the item weighs, or `nil` when it isn't given.
    public var weight: Weight?

    /// How the item protects its wearer, or `nil` when it doesn't.
    public var armor: Armor?

    /// Damage that the item does, or `nil` when it does none.
    public var damage: WeaponDamage?

    /// Properties of the item, with the amounts that they need, or `nil` when it has none.
    public var properties: Properties?

    /// Mastery properties of the item.
    public var masteries: Set<Sourced<ItemMastery>> = []

    /// Reach in feet of the item, or `nil` when it has the usual one.
    public var reach: Int?

    /// Lowest roll that is a critical hit with the item, or `nil` for the usual 20.
    public var criticalThreshold: Int?

    /// How the item carries people and things, or `nil` when it isn't a mount or a vehicle.
    public var transport: Transport?

    /// Charges that the item spends, or `nil` when it has none.
    public var charges: Charges?

    /// Bonuses that the item gives.
    public var bonuses: [Bonus: Int] = [:]

    /// Ability scores that the item changes, or `nil` when it changes none.
    public var abilityScores: AbilityScores?

    /// Speeds that the item changes, or `nil` when it changes none.
    public var speedChanges: SpeedChanges?

    /// Types of damage that the item gives resistance to.
    public var damageResistances: Set<Susceptible> = []

    /// Types of damage that the item gives immunity to.
    public var damageImmunities: Set<Susceptible> = []

    /// Types of damage that the item gives vulnerability to.
    public var damageVulnerabilities: Set<Susceptible> = []

    /// Conditions that the item gives immunity to.
    public var conditionImmunities: Set<Susceptible> = []

    /// Spells that the item casts, or `nil` when it casts none.
    public var attachedSpells: AttachedSpells?

    /// Level of the spell on the scroll, which is `0` for a cantrip, or `nil` when the item isn't a spell scroll.
    public var spellScrollLevel: Int?

    /// Characters that can cast their spells through the item, or `nil` when none can.
    public var focus: Focus?

    /// Type of spellcasting focus that the item is, or `nil` when it isn't one of these.
    public var focusType: FocusType?

    /// What the item can hold, or `nil` when it isn't a container.
    public var capacity: Capacity?

    /// Things that come with the item, in the order that it lists them.
    public var contents: [Content] = []

    /// Whether ``contents`` can't be bought or sold apart, such as the arrows of a bundle.
    public var isSoldWhole: Bool = false

    /// Items that this one stands for, such as each kind of a musical instrument, in the order that it lists them.
    public var items: [UID] = []

    /// Whether ``items`` are left out of the text of the item.
    public var hidesItems: Bool = false

    /// Light that the item sheds, with one for each way that it can.
    public var lights: [Light] = []

    /// Size of the item, or `nil` when it isn't given.
    public var dimensions: Dimensions?

    /// Properties that homebrew gives the item under names of its own.
    public var customProperties: [String: CustomProperty] = [:]

    // MARK: Entry

    /// Description of the item.
    public var entries: [Entry] = []

    /// Text about the item from other books, as given by ``additionalSources``.
    public var additionalEntries: [Entry] = []

    /// Whether ``entries`` refer to text that several items share.
    public var hasReferences: Bool = false

    /// Detail that completes the text that several items share, such as the color of a tattoo.
    public var primaryDetail: String?

    /// Second detail that completes the text that several items share.
    public var secondaryDetail: String?

    /// Decks of cards that the item is.
    public var seeAlsoDecks: Set<UID> = []

    /// Vehicles that the item is.
    public var seeAlsoVehicles: Set<UID> = []

    // MARK: Tags

    /// Class features that can make the item.
    public var classFeatures: Set<ClassFeature.Identifier> = []

    /// Whether the item lets a character speak or understand a language.
    public var givesLanguage: Bool = false

    /// Whether the item gives a character a proficiency.
    public var givesProficiency: Bool = false

    /// Tables of treasure that the item is in.
    public var lootTables: Set<UID> = []

    /// Optional features that can make the item.
    public var optionalFeatures: Set<UID> = []

    /// What the item is for, in broad terms.
    public var traits: Set<Trait> = []

    // MARK: Media

    /// Whether there is lore about the item.
    public var hasFluff: Bool = false

    /// Whether there are images of the item.
    public var hasFluffImages: Bool = false
}

extension Item: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .item

    /// Edition of the rules the item belongs to.
    ///
    /// Unless it is set, the edition is inferred. An item that has been reprinted belongs to the ``Edition/legacy``
    /// rules, and one that has not to the ``Edition/modern`` rules.
    public var edition: Edition {
        get { _edition ?? (reprintedAs.isEmpty ? .modern : .legacy) }
        set { _edition = newValue }
    }
}

extension Item: FluffProviding {
    /// Kind of content that the fluff of an item is.
    public static let fluffEntity: Entity = .itemFluff

    /// Identifiers to find the fluff of the item by, in order of preference.
    ///
    /// An item made from a magic variant that has no fluff of its own uses that of the variant.
    public var fluffIdentifiers: [FluffIdentifier] {
        [uid, magicVariant].compactMap(\.self).map { FluffIdentifier($0.name, source: $0.source) }
    }
}
