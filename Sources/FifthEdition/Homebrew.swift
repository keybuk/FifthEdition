//
//  Homebrew.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/5/26.
//
//  Derived from schema-template/homebrew.json
//  Version: 1.12.0

import Foundation
import MemberwiseInit

/// Homebrew.
///
/// ## Copies
/// Content of many kinds, such as a creature or spell, may be a ``Copy`` of another, its parent, which may come from a
/// book or from other homebrew. Content that has versions, such as a creature or a class, is followed by them, as it
/// is in the container of its kind. The versions of a subspecies are species, and come after the rest of those.
///
/// Decode with a ``DecodingConfiguration``, which holds templates, and the parents that are in other files. Decoding
/// resolves every copy, or throws ``UnresolvedCopiesError`` when some are missing, which lists every one that the
/// file needs:
///
/// ```swift
/// var configuration = Homebrew.DecodingConfiguration()
/// do {
///     homebrew = try decoder.decode(Homebrew.self, from: homebrewData, configuration: configuration)
/// } catch let error as UnresolvedCopiesError {
///     // Use error.sources[.creature] and error.sources[.spell] to find the files holding them.
///     bestiary.addParents(to: &configuration.creatures)
///     spells.addParents(to: &configuration.spells)
///     homebrew = try decoder.decode(Homebrew.self, from: homebrewData, configuration: configuration)
/// }
/// ```
///
/// ``addParents(_:of:to:)`` adds content of any kind to the part of the configuration for it, and ``addParents(to:)``
/// adds the content of other homebrew.
///
/// See <doc:Parsing#Resolving-Copies> for how to find and load the parents of content from the books.
///
/// ## Edition
/// Content takes its edition from ``Meta/edition``, unless it has its own, or the configuration holds that of its
/// source.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Homebrew: Equatable, Hashable, Sendable {
    /// Metadata.
    public var meta: Meta

    /// List of adventures.
    public var adventures: [Adventure] = []

    /// List of creatures.
    public var creatures: [Creature] = []

    /// List of legendary groups.
    public var legendaryGroups: [LegendaryGroup] = []

    /// List of books.
    public var books: [Book] = []

    /// List of classes.
    public var classes: [CharacterClass] = []

    /// List of subclasses.
    public var subclasses: [Subclass] = []

    /// List of features of classes.
    public var classFeatures: [ClassFeature] = []

    /// List of features of subclasses.
    public var subclassFeatures: [SubclassFeature] = []

    /// List of spells.
    public var spells: [Spell] = []

    /// Classes, and others, that have each of the ``spells``.
    ///
    /// Use this as you do the ``SpellSources`` for the spells of the books. Encoding throws when it has a spell that
    /// isn't in ``spells``.
    public var spellSources: SpellSources = [:]

    /// List of rules for actions.
    public var actions: [Action.Rules] = []

    /// List of items.
    public var items: [Item] = []

    /// List of groups of items.
    public var itemGroups: [Item] = []

    /// List of mundane items.
    public var baseItems: [Item] = []

    /// List of rules for properties of items.
    public var itemProperties: [ItemProperty.Rules] = []

    /// List of rules for types of item.
    public var itemTypes: [ItemType.Rules] = []

    /// List of text that several items share.
    public var itemEntries: [ItemEntry] = []

    /// List of text to add to the items of a type.
    public var itemTypeAdditions: [ItemType.AdditionalRules] = []

    /// List of rules for mastery properties.
    public var itemMasteries: [ItemMastery.Rules] = []

    /// List of magic that mundane items may have.
    ///
    /// Use ``MagicVariants/items(from:)`` to make the items, which also needs ``linkedLootTables``.
    public var magicVariants: [MagicVariant] = []

    /// Tables of treasure that items with magic are in, by the identifiers of the items.
    public var linkedLootTables: [UID: Set<UID>] = [:]

    /// List of backgrounds.
    public var backgrounds: [Background] = []

    /// List of character options.
    public var characterOptions: [CharacterOption] = []

    /// List of rules for conditions.
    public var conditions: [Condition.Rules] = []

    /// List of rules for diseases.
    public var diseases: [Disease.Rules] = []

    /// List of rules for statuses.
    public var statuses: [Status.Rules] = []

    /// List of cults.
    public var cults: [Cult] = []

    /// List of boons.
    public var boons: [Boon] = []

    /// List of deities.
    public var deities: [Deity] = []

    /// List of groups of encounter tables.
    public var encounterTableGroups: [EncounterTableGroup] = []

    /// List of feats.
    public var feats: [Feat] = []

    /// List of rules for languages.
    public var languages: [Language.Rules] = []

    /// List of groups of name tables.
    public var nameTableGroups: [NameTableGroup] = []

    /// List of objects.
    public var objects: [Object] = []

    /// List of optional features.
    public var optionalFeatures: [OptionalFeature] = []

    /// List of psionics.
    public var psionics: [Psionic] = []

    /// List of species.
    public var species: [Species] = []

    /// List of subspecies, which may be of species from another source.
    public var subspecies: [Subspecies] = []

    /// List of recipes.
    public var recipes: [Recipe] = []

    /// List of rewards.
    public var rewards: [Reward] = []

    /// List of tables.
    public var tables: [Table] = []

    /// List of traps.
    public var traps: [Trap] = []

    /// List of hazards.
    public var hazards: [Hazard] = []

    /// List of rules.
    public var rules: [Rule] = []

    /// List of vehicles.
    public var vehicles: [Vehicle] = []

    /// List of upgrades for vehicles.
    public var vehicleUpgrades: [VehicleUpgrade] = []

    /// List of rules for skills.
    public var skills: [Skill.Rules] = []

    /// List of rules for senses.
    public var senses: [Sense.Rules] = []

    /// List of decks.
    public var decks: [Deck] = []

    /// List of cards.
    public var cards: [Card] = []

    /// List of bastion facilities.
    public var facilities: [BastionFacility] = []
}

extension Homebrew: ContentContainer {
    /// Collections of content in the homebrew.
    ///
    /// None has a ``ContentCollection/location``, because homebrew isn't found at a fixed place.
    public static let collections: [ContentCollection<Self>] = [
        .init(\.adventures),
        .init(\.creatures),
        .init(\.legendaryGroups),
        .init(\.books),
        .init(\.classes),
        .init(\.subclasses),
        .init(\.classFeatures),
        .init(\.subclassFeatures),
        .init(\.spells),
        .init(\.actions),
        .init(\.items),
        .init(\.itemGroups, entity: .itemGroup),
        .init(\.baseItems, entity: .baseItem),
        .init(\.itemProperties),
        .init(\.itemTypes),
        .init(\.itemEntries),
        .init(\.itemTypeAdditions),
        .init(\.itemMasteries),
        .init(\.magicVariants),
        .init(\.backgrounds),
        .init(\.characterOptions),
        .init(\.conditions),
        .init(\.diseases),
        .init(\.statuses),
        .init(\.cults),
        .init(\.boons),
        .init(\.deities),
        .init(\.encounterTableGroups),
        .init(\.feats),
        .init(\.languages),
        .init(\.nameTableGroups),
        .init(\.objects),
        .init(\.optionalFeatures),
        .init(\.psionics),
        .init(\.species),
        .init(\.subspecies),
        .init(\.recipes),
        .init(\.rewards),
        .init(\.tables),
        .init(\.traps),
        .init(\.hazards),
        .init(\.rules),
        .init(\.vehicles),
        .init(\.vehicleUpgrades),
        .init(\.skills),
        .init(\.senses),
        .init(\.decks),
        .init(\.cards),
        .init(\.facilities),
    ]
}

public extension Homebrew {
    /// Homebrew Metadata.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Meta: Equatable, Hashable, Sendable {
        /// Sources defined by the homebrew.
        public var sources: Set<Source>

        /// Types of psionics defined by the homebrew.
        public var psionicTypes: [Psionic.PsionicType: PsionicType] = [:]

        /// When the homebrew was added to the repository.
        ///
        /// Not guaranteed to be anywhere near accurate.
        public var added: Date

        /// When the homebrew was last modified.
        ///
        /// Not guaranteed to be anywhere near accurate.
        public var lastModified: Date

        /// File hash.
        ///
        /// Used to automatically update the value of ``lastModified``.
        public var lastModifiedHash: String?

        /// Dependencies.
        ///
        /// Entities from these sources can be extended/referenced in this homebrew for the given entity type.
        ///
        /// - Note: When copying classes/subclasses/class features/subclass features, the values set should consist of
        ///   class identifies matching the keys in the class index.
        public var dependencies: [Entity: Set<String>] = [:]

        /// Includes.
        ///
        /// Additional dependency sources to be included for the given entity type when using this homebrew.
        ///
        /// - Note: When copying classes/subclasses/class features/subclass features, the values set should consist of
        ///   class identifies matching the keys in the class index.
        public var includes: [Entity: Set<String>] = [:]

        /// Internal copies.
        ///
        /// Entities that are copied from within the current homebrew.
        public var internalCopies: Set<Entity> = []

        /// Whether this homebrew should be ignored by any indexer.
        public var isUnlisted: Bool = false

        /// Status of the homebrew.
        public var status: Status?

        /// Rules edition this homebrew is compatible with.
        public var edition: Edition
    }
}

public extension Homebrew.Meta {
    /// Description of a source.
    ///
    /// A source could be, for example, a homebrew PDF, book, or blog post.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Source: Equatable, Hashable, Sendable {
        /// Source identifier.
        public var source: String

        /// Abbreviated form of the source.
        public var abbreviation: String

        /// HTML hex color code this source should use when displayed in lists, e.g. 'ff00ff'.
        public var color: String?

        /// As ``color``, but for night mode themes.
        public var colorNight: String?

        /// Full title of the source.
        public var name: String

        /// List of authors who created the homebrew source.,
        public var authors: [String] = []

        /// List of people who contributed to converting the source to 5etools format.
        public var convertedBy: [String] = []

        /// Date of release of the source,
        public var released: Date?

        /// Source version.
        ///
        /// e.g. "1.2.3".
        public var version: String

        /// Direct link to the source, if available in web form or on a store.
        public var url: URL?

        /// Whether this is a partnered source.
        ///
        /// Usually shown under the "Partnered" section of "https://www.dndbeyond.com/sources".
        public var isPartnered: Bool = false
    }
}

public extension Homebrew.Meta {
    /// Description of a type of psionic.
    ///
    /// A psionic has only the tag of its type, such as "GD", which this names.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct PsionicType: Equatable, Hashable, Sendable {
        /// Name of the type, such as "Greater Discipline".
        public var name: String

        /// Abbreviated name of the type for use in lists, such as "G. Discipline".
        public var abbreviation: String

        /// HTML hex color code this type should use when displayed in lists, e.g. 'ff00ff'.
        public var color: String?

        /// Whether psionics of this type have an order.
        public var hasOrder: Bool = false

        /// Whether the order is printed in parentheses after the type, rather than before it.
        ///
        /// For example, "Greater Discipline (Awakened)" rather than "Awakened Greater Discipline".
        public var isOrderInParentheses: Bool = false
    }
}

public extension Homebrew.Meta {
    /// Status of the homebrew.
    enum Status: String, CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Homebrew is ready for use, and is in an internally consistent state.
        case ready

        /// Homebrew is e.g. incomplete, or partially migrated between versions of the source document(s).
        case wip

        /// Using this homebrew is inadvisable, because while it is schema-passing, it breaks clients which attempt to
        /// use it.
        case invalid

        /// Homebrew is ready for use, but that using it is inadvisable, because e.g. it has been superseded by another
        /// brew.
        case deprecated
    }
}
