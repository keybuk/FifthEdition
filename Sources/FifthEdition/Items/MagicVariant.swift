//
//  MagicVariant.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Magic that many mundane items can have, such as that of a +1 weapon.
///
/// The books describe the magic once, and which items can have it. ``requirements`` and ``exclusions`` say which those
/// are, and ``inherited`` holds what each of them gets.
///
/// ## Parsing
/// The collection of magic variants in the 5etools data is obtained by parsing ``MagicVariants`` and iterating the
/// ``MagicVariants/variants`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct MagicVariant: Equatable, Hashable, Sendable {
    // MARK: Source

    /// Variant that this is a copy of.
    ///
    /// Set when the variant is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// Type that the variant has in lists of items.
    public var type: Sourced<ItemType>?

    /// Whether the items that can have the magic are ammunition.
    public var isAmmunition: Bool = false

    /// What an item needs to have the magic, of which it has to meet one.
    public var requirements: [Requirement]

    /// What keeps an item from having the magic, when it meets any one of them.
    public var exclusions: [Requirement] = []

    /// Properties that homebrew gives the variant itself under names of its own.
    ///
    /// Those that each item gets are the ``Item/customProperties`` of ``inherited``.
    public var customProperties: [String: CustomProperty] = [:]

    // MARK: Inherited

    /// Text that goes before the name of the item.
    public var namePrefix: String?

    /// Text that goes after the name of the item.
    public var nameSuffix: String?

    /// Text that is taken out of the name of the item before the rest is added.
    public var nameRemoved: String?

    /// How the cost of the item changes, or `nil` when the item with the magic has no price.
    public var costChange: AmountChange?

    /// How the weight of the item changes, or `nil` when it doesn't.
    public var weightChange: AmountChange?

    /// Properties that the item gets, as well as those it has.
    public var addedProperties: Set<Sourced<ItemProperty>> = []

    /// Whether armor with the magic no longer gives disadvantage on Dexterity (Stealth) checks.
    public var removesStealthDisadvantage: Bool = false

    /// Whether armor with the magic no longer needs a Strength score.
    public var removesStrengthRequirement: Bool = false

    /// Whether the item becomes armor for a mount.
    public var isBarding: Bool = false

    /// Everything else that the item gets.
    ///
    /// This has the name of the variant, and says where the variant was published.
    ///
    /// Text in ``Item/entries`` may stand for a value of the item, such as `{=baseName}` for its name.
    public var inherited: Item

    // MARK: Entry

    /// Description of the magic, or empty when it is the same as that of an item with it.
    public var entries: [Entry] = []
}

extension MagicVariant: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .magicVariant

    /// Name of the variant.
    public var name: String {
        get { inherited.name }
        set { inherited.name = newValue }
    }

    /// Source identifier.
    public var source: String {
        get { inherited.source }
        set { inherited.source = newValue }
    }

    /// Page in the source.
    public var page: Page? {
        get { inherited.page }
        set { inherited.page = newValue }
    }

    /// Reference to the variant in the SRD 5.1.
    public var srd: Reference? {
        get { inherited.srd }
        set { inherited.srd = newValue }
    }

    /// Reference to the variant in the SRD 5.2.
    public var srd52: Reference? {
        get { inherited.srd52 }
        set { inherited.srd52 = newValue }
    }

    /// Reference to the variant in the 2014 Basic Rules.
    public var basicRules: Reference? {
        get { inherited.basicRules }
        set { inherited.basicRules = newValue }
    }

    /// Reference to the variant in the 2024 Basic Rules.
    public var basicRules2024: Reference? {
        get { inherited.basicRules2024 }
        set { inherited.basicRules2024 = newValue }
    }

    /// Where the variant is reprinted.
    public var reprintedAs: Set<Reprint> {
        get { inherited.reprintedAs }
        set { inherited.reprintedAs = newValue }
    }
}

extension MagicVariant: EditionStoring {
    /// Edition that the variant's edition was set to, or `nil` when it is inferred.
    var _edition: Edition? {
        get { inherited._edition }
        set { inherited._edition = newValue }
    }
}

extension MagicVariant: FluffProviding {
    /// Kind of content that the fluff of a magic variant is, which is that of an item.
    public static let fluffEntity: Entity = .itemFluff

    /// Whether there is lore about the variant.
    public var hasFluff: Bool {
        get { inherited.hasFluff }
        set { inherited.hasFluff = newValue }
    }

    /// Whether there are images of the variant.
    public var hasFluffImages: Bool {
        get { inherited.hasFluffImages }
        set { inherited.hasFluffImages = newValue }
    }
}

extension MagicVariant: EditionInferring {
    /// Whether the edition was inferred from the source, because the variant doesn't say which it is for.
    var isEditionInferred: Bool {
        get { inherited.isEditionInferred }
        set { inherited.isEditionInferred = newValue }
    }
}
