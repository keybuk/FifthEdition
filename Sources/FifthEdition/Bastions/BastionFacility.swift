//
//  BastionFacility.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit
import RawRepresentableOptions

/// Facility of a bastion, which is the home that a character builds.
///
/// A basic facility is a room to live in. A special facility has hirelings, who carry out one of its orders each time
/// that the character takes a turn with their bastion.
///
/// ## Parsing
/// The collection of facilities in the 5etools data is obtained by parsing ``BastionFacilities`` and iterating the
/// ``BastionFacilities/facilities`` collection.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct BastionFacility: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the facility.
    public var name: String

    /// Alternative names for the facility.
    public var alias: Set<String> = []

    // MARK: Source

    /// Source identifier this facility comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this facility is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this facility is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this facility is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this facility is present in 5.5e/2024 Basic Rules.
    public var basicRules2024: Reference?

    /// Other sources that the facility comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the facility.
    public var referenceSources: Set<String> = []

    /// Where the facility is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Facility that this is a copy of.
    ///
    /// Set when the facility is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// Type of the facility.
    public var type: FacilityType

    /// Lowest level of character that can have the facility, or `nil` if any can.
    public var level: Int?

    /// Requirements that a character must meet to have the facility, besides its level.
    ///
    /// The character needs to meet only one of them.
    public var prerequisites: [Prerequisite] = []

    /// Sizes that the facility can be.
    public var spaces: Set<Space> = []

    /// Hirelings who work in the facility, with a count for each size when it depends on the size.
    public var hirelings: Set<HirelingCount> = []

    /// Orders that a character can give to the hirelings of the facility.
    public var orders: Set<Order> = []

    // MARK: Entry

    /// Description of the facility.
    public var entries: [Entry] = []

    // MARK: Media

    /// Whether there is lore about the facility.
    public var hasFluff: Bool = false

    /// Whether there are images of the facility.
    public var hasFluffImages: Bool = false
}

extension BastionFacility: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .bastionFacility
}

extension BastionFacility: EditionStoring {}

extension BastionFacility: FluffProviding {
    /// Kind of content that the fluff of a bastion facility is.
    public static let fluffEntity: Entity = .bastionFacilityFluff
}

public extension BastionFacility {
    /// Type of a facility.
    @RawRepresentableOptions
    struct FacilityType: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Room such as a bedroom or kitchen, which has no effect on the game.
        public static var basic: Self

        /// Facility with hirelings, who follow orders.
        public static var special: Self
    }
}

public extension BastionFacility {
    /// Order that a character can give to the hirelings of a facility.
    @RawRepresentableOptions
    struct Order: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Make an item.
        public static var craft: Self

        /// Give the character, or someone else, a benefit for a while.
        public static var empower: Self

        /// Gather a resource that the facility produces.
        public static var harvest: Self

        /// Look after the bastion, and hope that nothing happens to it.
        public static var maintain: Self

        /// Bring creatures to the bastion, often to defend it.
        public static var recruit: Self

        /// Find something out.
        public static var research: Self

        /// Buy and sell goods or services.
        public static var trade: Self
    }
}

extension BastionFacility.Order: Comparable {
    /// Orders are ordered by name.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
