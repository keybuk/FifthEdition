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
    private enum Options: String {
        /// Any artisan's tools.
        case artisansTools = "artisan's tools"

        /// Alchemist's supplies.
        case alchemistsSupplies = "alchemist's supplies"

        /// Brewer's supplies.
        case brewersSupplies = "brewer's supplies"

        /// Calligrapher's supplies.
        case calligraphersSupplies = "calligrapher's supplies"

        /// Carpenter's tools.
        case carpentersTools = "carpenter's tools"

        /// Cartographer's tools.
        case cartographersTools = "cartographer's tools"

        /// Cobbler's tools.
        case cobblersTools = "cobbler's tools"

        /// Cook's utensils.
        case cooksUtensils = "cook's utensils"

        /// Glassblower's tools.
        case glassblowersTools = "glassblower's tools"

        /// Jeweler's tools.
        case jewelersTools = "jeweler's tools"

        /// Leatherworker's tools.
        case leatherworkersTools = "leatherworker's tools"

        /// Mason's tools.
        case masonsTools = "mason's tools"

        /// Painter's supplies.
        case paintersSupplies = "painter's supplies"

        /// Potter's tools.
        case pottersTools = "potter's tools"

        /// Smith's tools.
        case smithsTools = "smith's tools"

        /// Tinker's tools.
        case tinkersTools = "tinker's tools"

        /// Weaver's tools.
        case weaversTools = "weaver's tools"

        /// Woodcarver's tools.
        case woodcarversTools = "woodcarver's tools"

        /// Disguise kit.
        case disguiseKit = "disguise kit"

        /// Forgery kit.
        case forgeryKit = "forgery kit"

        /// Any gaming set.
        case gamingSet = "gaming set"

        /// Dragonchess set.
        case dragonchessSet = "dragonchess set"

        /// Dice set.
        case diceSet = "dice set"

        /// Playing card set.
        case playingCardSet = "playing card set"

        /// Playing cards.
        case playingCards = "playing cards"

        /// Three-dragon ante set.
        case threeDragonAnteSet = "three-dragon ante set"

        /// Herbalism kit.
        case herbalismKit = "herbalism kit"

        /// Any musical instrument.
        case musicalInstrument = "musical instrument"

        /// Bagpipes.
        case bagpipes

        /// Drum.
        case drum

        /// Dulcimer.
        case dulcimer

        /// Flute.
        case flute

        /// Horn.
        case horn

        /// Lute.
        case lute

        /// Lyre.
        case lyre

        /// Pan flute.
        case panFlute = "pan flute"

        /// Shawm.
        case shawm

        /// Viol.
        case viol

        /// Navigator's tools.
        case navigatorsTools = "navigator's tools"

        /// Thieves' tools.
        case thievesTools = "thieves' tools"

        /// Poisoner's kit.
        case poisonersKit = "poisoner's kit"

        /// Any vehicles.
        case vehicles

        /// Vehicles that travel by air.
        case vehiclesAir = "vehicles (air)"

        /// Vehicles that travel by land.
        case vehiclesLand = "vehicles (land)"

        /// Vehicles that travel by water.
        case vehiclesWater = "vehicles (water)"

        /// Vehicles that travel through space.
        case vehiclesSpace = "vehicles (space)"
    }
}
