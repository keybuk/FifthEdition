//
//  Tool.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/14/26.
//

import MemberwiseInit
import RawRepresentableOptions

/// Gear.
///
/// Monsters have proficiency with their equipment. If a monster has equipment that can be given away or retrieved, the
/// items are given in the stat block.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct Gear: Equatable, Hashable, Sendable {
    /// Item name.
    public var name: String

    /// Source identifier the item comes from.
    public var source: String

    /// Alternate name to use for display.
    public var displayName: String?

    /// Quantity of item equipped.
    public var quantity: Int = 1
}

public extension Gear {
    /// Initialize gear from a uid.
    /// - Parameters:
    ///   - uid: Name and source in uid format.
    ///   - displayName: Alternate name to use for display.
    ///   - quantity: Quantity of item equipped.
    init?(uid: String, displayName: String? = nil, quantity: Int = 1) {
        guard let index = uid.firstIndex(of: "|") else { return nil }

        // Capitalization of English game term not localized.
        name = uid[..<index].capitalized
        source = uid[uid.index(after: index)...].uppercased()

        self.displayName = displayName
        self.quantity = quantity
    }

    /// Returns the gear name and source in uid format.
    var uid: String {
        "\(name.lowercased())|\(source.lowercased())"
    }
}

extension Gear: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        if (lhs.displayName ?? lhs.name) != (rhs.displayName ?? rhs.name) {
            (lhs.displayName ?? lhs.name) < (rhs.displayName ?? rhs.name)
        } else if lhs.name != rhs.name {
            lhs.name < rhs.name
        } else if lhs.displayName != rhs.displayName {
            lhs.displayName == nil
        } else if lhs.source != rhs.source {
            lhs.source < rhs.source
        } else {
            lhs.quantity < rhs.quantity
        }
    }
}

/// Tools.
///
/// If a creature has proficiency with a tool, it can add its Proficiency Bonus to any ability check made using the
/// tool.
@RawRepresentableOptions
public struct Tool: CaseIterable, Codable, CodingKeyRepresentable, Equatable, Hashable, Sendable {
    /// Any artisan's tools.
    @Option("artisan's tools") public static var artisansTools: Self

    /// Alchemist's supplies.
    @Option("alchemist's supplies") public static var alchemistsSupplies: Self

    /// Brewer's supplies.
    @Option("brewer's supplies") public static var brewersSupplies: Self

    /// Calligrapher's supplies.
    @Option("calligrapher's supplies") public static var calligraphersSupplies: Self

    /// Carpenter's tools.
    @Option("carpenter's tools") public static var carpentersTools: Self

    /// Cartographer's tools.
    @Option("cartographer's tools") public static var cartographersTools: Self

    /// Cobbler's tools.
    @Option("cobbler's tools") public static var cobblersTools: Self

    /// Cook's utensils.
    @Option("cook's utensils") public static var cooksUtensils: Self

    /// Glassblower's tools.
    @Option("glassblower's tools") public static var glassblowersTools: Self

    /// Jeweler's tools.
    @Option("jeweler's tools") public static var jewelersTools: Self

    /// Leatherworker's tools.
    @Option("leatherworker's tools") public static var leatherworkersTools: Self

    /// Mason's tools.
    @Option("mason's tools") public static var masonsTools: Self

    /// Painter's supplies.
    @Option("painter's supplies") public static var paintersSupplies: Self

    /// Potter's tools.
    @Option("potter's tools") public static var pottersTools: Self

    /// Smith's tools.
    @Option("smith's tools") public static var smithsTools: Self

    /// Tinker's tools.
    @Option("tinker's tools") public static var tinkersTools: Self

    /// Weaver's tools.
    @Option("weaver's tools") public static var weaversTools: Self

    /// Woodcarver's tools.
    @Option("woodcarver's tools") public static var woodcarversTools: Self

    /// Disguise kit.
    @Option("disguise kit") public static var disguiseKit: Self

    /// Forgery kit.
    @Option("forgery kit") public static var forgeryKit: Self

    /// Any gaming set.
    @Option("gaming set") public static var gamingSet: Self

    /// Dragonchess set.
    @Option("dragonchess set") public static var dragonchessSet: Self

    /// Dice set.
    @Option("dice set") public static var diceSet: Self

    /// Playing card set.
    @Option("playing card set") public static var playingCardSet: Self

    /// Playing cards.
    @Option("playing cards") public static var playingCards: Self

    /// Three-dragon ante set.
    @Option("three-dragon ante set") public static var threeDragonAnteSet: Self

    /// Herbalism kit.
    @Option("herbalism kit") public static var herbalismKit: Self

    /// Any musical instrument.
    @Option("musical instrument") public static var musicalInstrument: Self

    /// Bagpipes.
    public static var bagpipes: Self

    /// Drum.
    public static var drum: Self

    /// Dulcimer.
    public static var dulcimer: Self

    /// Flute.
    public static var flute: Self

    /// Horn.
    public static var horn: Self

    /// Lute.
    public static var lute: Self

    /// Lyre.
    public static var lyre: Self

    /// Pan flute.
    @Option("pan flute") public static var panFlute: Self

    /// Shawm.
    public static var shawm: Self

    /// Viol.
    public static var viol: Self

    /// Navigator's tools.
    @Option("navigator's tools") public static var navigatorsTools: Self

    /// Thieves' tools.
    @Option("thieves' tools") public static var thievesTools: Self

    /// Poisoner's kit.
    @Option("poisoner's kit") public static var poisonersKit: Self

    /// Any vehicles.
    public static var vehicles: Self

    /// Vehicles that travel by air.
    @Option("vehicles (air)") public static var vehiclesAir: Self

    /// Vehicles that travel by land.
    @Option("vehicles (land)") public static var vehiclesLand: Self

    /// Vehicles that travel by water.
    @Option("vehicles (water)") public static var vehiclesWater: Self

    /// Vehicles that travel through space.
    @Option("vehicles (space)") public static var vehiclesSpace: Self
}
