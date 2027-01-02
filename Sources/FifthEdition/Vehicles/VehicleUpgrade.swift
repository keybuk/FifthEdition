//
//  VehicleUpgrade.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// Upgrade that can be made to a ship or an infernal war machine.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct VehicleUpgrade: Equatable, Hashable, Sendable {
    // MARK: Name

    /// Name of the upgrade.
    public var name: String

    // MARK: Source

    /// Source identifier this upgrade comes from.
    public var source: String

    /// Page number in ``source``.
    public var page: Page?

    /// Whether this upgrade is present in SRD 5.1.
    public var srd: Reference?

    /// Whether this upgrade is present in SRD 5.2.
    public var srd52: Reference?

    /// Whether this upgrade is present in 5e/2014 Basic Rules.
    public var basicRules: Reference?

    /// Whether this upgrade is present in 5.5e/2024 Basic Rules
    public var basicRules2024: Reference?

    /// Whether this upgrade is from a legacy source.
    public var isLegacy: Bool = false

    /// Other sources that the upgrade comes from.
    public var otherSources: Set<Citation> = []

    /// Sources that reference the upgrade.
    public var referenceSources: Set<String> = []

    /// Where the upgrade is reprinted.
    public var reprintedAs: Set<Reprint> = []

    /// Edition that ``edition`` was set to, or `nil` when it is inferred.
    @Init(.public, label: "edition")
    var _edition: Edition?

    /// Upgrade that this is a copy of.
    ///
    /// Set when the upgrade is decoded as a ``Copy`` of its parent. It is encoded along with every property that was
    /// taken from the parent.
    public var copyOf: UID?

    // MARK: Stats

    /// What the upgrade is for.
    public var types: Set<VehicleUpgradeType> = []

    /// What the upgrade costs.
    public var cost: Cost?

    // MARK: Entry

    /// Description of the upgrade.
    public var entries: [Entry] = []

    // MARK: Media

    /// Whether there is lore about the upgrade.
    public var hasFluff: Bool = false

    /// Whether there are images of the upgrade.
    public var hasFluffImages: Bool = false
}

extension VehicleUpgrade: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .vehicleUpgrade
}

extension VehicleUpgrade: EditionStoring {}
