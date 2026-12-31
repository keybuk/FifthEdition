//
//  Reward.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit
import RawRepresentableOptions

/// Supernatural reward for a character, such as a blessing from a god or a charm.
///
/// Not all of them are welcome: curses, and creatures that move in and won't leave, are rewards too.
///
/// ## Parsing
/// The collection of rewards in the 5etools data is obtained by parsing ``Rewards`` and iterating the
/// ``Rewards/rewards`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Reward: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the reward.
    public var name: String

    // MARK: Source

    /// Source identifier this reward comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this reward is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this reward is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this reward is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this reward is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Whether this reward is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the reward comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the reward.
    public var referenceSources: Set<String> = []

    /// Where the reward is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Reward that this is a copy of.
    ///
    /// Set when the reward is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// Type of the reward.
    public var type: RewardType

    /// How rare the reward is, or `nil` when the source doesn't say.
    public var rarity: Rarity?

    // MARK: Entry

    /// Changes that the reward makes to ability scores.
    public var abilityScoreAdjustment: Entry?

    /// Description of the reward.
    public var entries: [Entry]

    /// Facilities of a bastion to read about, such as the one that grants the reward.
    public var seeAlsoFacilities: [UID] = []

    // MARK: Tags

    /// Spells that the reward gives, with a set for each choice that the player has.
    public var additionalSpells: [AdditionalSpells] = []

    // MARK: Media

    /// Whether there is lore about the reward.
    public var hasFluff: Bool = false

    /// Whether there are images of the reward.
    public var hasFluffImages: Bool = false
}

extension Reward: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .reward
}

extension Reward: EditionStoring {}

extension Reward: FluffProviding {
    /// Kind of content that the fluff of a reward is.
    public static let fluffEntity: Entity = .rewardFluff
}

public extension Reward {
    /// Type of a reward.
    @RawRepresentableOptions
    struct RewardType: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Lasting gift from a god, for a worthy deed.
        @Option("Blessing") public static var blessing: Self

        /// Epic gift for a character who has reached the highest level.
        @Option("Boon") public static var boon: Self

        /// Minor gift, which is gone once it is used up.
        @Option("Charm") public static var charm: Self

        /// Gift that the character would rather return.
        @Option("Curse") public static var curse: Self

        /// Power left behind by a dragon.
        @Option("Draconic Gift") public static var draconicGift: Self

        /// Piece of another's suffering, to be carried around.
        @Option("Fragment of Suffering") public static var fragmentOfSuffering: Self

        /// Spirit that lives in the character, as a guest or otherwise.
        @Option("Inhabitation") public static var inhabitation: Self

        /// Reward of a type that has no name of its own.
        @Option("Other") public static var other: Self

        /// Favor from a god for devotion to them.
        @Option("Piety Trait") public static var pietyTrait: Self
    }
}
