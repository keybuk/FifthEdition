//
//  ItemType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

/// Type of item.
///
/// A type is identified by the abbreviation that the data uses for it, and ``name`` is what the books call it.
@RawRepresentableOptions
public struct ItemType: CaseIterable, Codable, Equatable, Hashable, Sendable {
    /// Gear for adventurers, such as rope.
    @Option("G") public static var adventuringGear: Self

    /// Vehicle that flies, such as an airship.
    @Option("AIR") public static var airVehicle: Self

    /// Ammunition, such as arrows and bolts.
    @Option("A") public static var ammunition: Self

    /// Tools of a trade.
    @Option("AT") public static var artisansTools: Self

    /// Treasure that is a work of art.
    @Option("$A") public static var artObject: Self

    /// Treasure in coins.
    @Option("$C") public static var coinage: Self

    /// Things that go bang, such as dynamite.
    @Option("EXP") public static var explosive: Self

    /// Ammunition of firearms, such as bullets and energy cells.
    @Option("AF") public static var firearmAmmunition: Self

    /// Things to eat and drink.
    @Option("FD") public static var foodAndDrink: Self

    /// Set for playing a game, such as dice.
    @Option("GS") public static var gamingSet: Self

    /// Treasure in precious stones.
    @Option("$G") public static var gemstone: Self

    /// Magic that applies to many items, such as a +1 weapon.
    @Option("GV") public static var genericVariant: Self

    /// Heavy armor, such as plate.
    @Option("HA") public static var heavyArmor: Self

    /// Musical instrument.
    @Option("INS") public static var instrument: Self

    /// Vehicle that is drawn, such as a cart.
    @Option("VEH") public static var landVehicle: Self

    /// Light armor, such as leather.
    @Option("LA") public static var lightArmor: Self

    /// Medium armor, such as a breastplate.
    @Option("MA") public static var mediumArmor: Self

    /// Weapon to hit with.
    @Option("M") public static var meleeWeapon: Self

    /// Animal to ride.
    @Option("MNT") public static var mount: Self

    /// Magic to drink.
    @Option("P") public static var potion: Self

    /// Weapon to shoot with.
    @Option("R") public static var rangedWeapon: Self

    /// Magic to wear on a finger.
    @Option("RG") public static var ring: Self

    /// Magic to hold, that is too heavy to be a wand.
    @Option("RD") public static var rod: Self

    /// Magic to read.
    @Option("SC") public static var scroll: Self

    /// Shield, which is held rather than worn.
    @Option("S") public static var shield: Self

    /// Vehicle that travels between worlds.
    @Option("SPC") public static var spaceVehicle: Self

    /// Focus for casting spells, such as a holy symbol.
    @Option("SCF") public static var spellcastingFocus: Self

    /// Things that a mount wears.
    @Option("TAH") public static var tackAndHarness: Self

    /// Tools that are not those of a trade, such as thieves' tools.
    @Option("T") public static var tool: Self

    /// Bar of metal to trade with.
    @Option("TB") public static var tradeBar: Self

    /// Goods to trade with, such as salt.
    @Option("TG") public static var tradeGood: Self

    /// Treasure of any kind.
    @Option("$") public static var treasure: Self

    /// Magic to point at things.
    @Option("WD") public static var wand: Self

    /// Vehicle that floats.
    @Option("SHP") public static var waterVehicle: Self

    /// Anything else.
    @Option("OTH") public static var other: Self
}

extension ItemType: Comparable {
    /// Types are ordered by name, as in the books' lists of them.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        (lhs.name, lhs.rawValue) < (rhs.name, rhs.rawValue)
    }
}

public extension ItemType {
    /// Name of the type, or its abbreviation when it isn't one of the options.
    var name: String {
        switch self {
        case .adventuringGear: "Adventuring Gear"
        case .airVehicle: "Vehicle (Air)"
        case .ammunition: "Ammunition"
        case .artisansTools: "Artisan's Tools"
        case .artObject: "Treasure (Art Object)"
        case .coinage: "Treasure (Coinage)"
        case .explosive: "Explosive"
        case .firearmAmmunition: "Ammunition"
        case .foodAndDrink: "Food and Drink"
        case .gamingSet: "Gaming Set"
        case .gemstone: "Treasure (Gemstone)"
        case .genericVariant: "Generic Variant"
        case .heavyArmor: "Heavy Armor"
        case .instrument: "Instrument"
        case .landVehicle: "Vehicle (Land)"
        case .lightArmor: "Light Armor"
        case .mediumArmor: "Medium Armor"
        case .meleeWeapon: "Melee Weapon"
        case .mount: "Mount"
        case .potion: "Potion"
        case .rangedWeapon: "Ranged Weapon"
        case .ring: "Ring"
        case .rod: "Rod"
        case .scroll: "Scroll"
        case .shield: "Shield"
        case .spaceVehicle: "Vehicle (Space)"
        case .spellcastingFocus: "Spellcasting Focus"
        case .tackAndHarness: "Tack and Harness"
        case .tool: "Tool"
        case .tradeBar: "Trade Bar"
        case .tradeGood: "Trade Good"
        case .treasure: "Treasure"
        case .wand: "Wand"
        case .waterVehicle: "Vehicle (Water)"
        case .other: "Other"
        default: rawValue
        }
    }
}
