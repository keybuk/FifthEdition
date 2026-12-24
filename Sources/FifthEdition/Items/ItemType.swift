//
//  ItemType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import RawRepresentableOptions

/// Type of item.
@RawRepresentableOptions
public struct ItemType: CaseIterable, Equatable, Hashable, Sendable {
    /// Gear for adventurers, such as rope.
    @Option("Adventuring Gear") public static var adventuringGear: Self

    /// Vehicle that flies, such as an airship.
    @Option("Vehicle (Air)") public static var airVehicle: Self

    /// Ammunition, such as arrows and bolts.
    @Option("Ammunition") public static var ammunition: Self

    /// Tools of a trade.
    @Option("Artisan's Tools") public static var artisansTools: Self

    /// Treasure that is a work of art.
    @Option("Treasure (Art Object)") public static var artObject: Self

    /// Treasure in coins.
    @Option("Treasure (Coinage)") public static var coinage: Self

    /// Things that go bang, such as dynamite.
    @Option("Explosive") public static var explosive: Self

    /// Ammunition of firearms, such as bullets and energy cells.
    @Option("Firearm Ammunition") public static var firearmAmmunition: Self

    /// Things to eat and drink.
    @Option("Food and Drink") public static var foodAndDrink: Self

    /// Set for playing a game, such as dice.
    @Option("Gaming Set") public static var gamingSet: Self

    /// Treasure in precious stones.
    @Option("Treasure (Gemstone)") public static var gemstone: Self

    /// Magic that applies to many items, such as a +1 weapon.
    @Option("Generic Variant") public static var genericVariant: Self

    /// Heavy armor, such as plate.
    @Option("Heavy Armor") public static var heavyArmor: Self

    /// Musical instrument.
    @Option("Instrument") public static var instrument: Self

    /// Vehicle that is drawn, such as a cart.
    @Option("Vehicle (Land)") public static var landVehicle: Self

    /// Light armor, such as leather.
    @Option("Light Armor") public static var lightArmor: Self

    /// Medium armor, such as a breastplate.
    @Option("Medium Armor") public static var mediumArmor: Self

    /// Weapon to hit with.
    @Option("Melee Weapon") public static var meleeWeapon: Self

    /// Animal to ride.
    @Option("Mount") public static var mount: Self

    /// Magic to drink.
    @Option("Potion") public static var potion: Self

    /// Weapon to shoot with.
    @Option("Ranged Weapon") public static var rangedWeapon: Self

    /// Magic to wear on a finger.
    @Option("Ring") public static var ring: Self

    /// Magic to hold, that is too heavy to be a wand.
    @Option("Rod") public static var rod: Self

    /// Magic to read.
    @Option("Scroll") public static var scroll: Self

    /// Shield, which is held rather than worn.
    @Option("Shield") public static var shield: Self

    /// Vehicle that travels between worlds.
    @Option("Vehicle (Space)") public static var spaceVehicle: Self

    /// Focus for casting spells, such as a holy symbol.
    @Option("Spellcasting Focus") public static var spellcastingFocus: Self

    /// Things that a mount wears.
    @Option("Tack and Harness") public static var tackAndHarness: Self

    /// Tools that are not those of a trade, such as thieves' tools.
    @Option("Tool") public static var tool: Self

    /// Bar of metal to trade with.
    @Option("Trade Bar") public static var tradeBar: Self

    /// Goods to trade with, such as salt.
    @Option("Trade Good") public static var tradeGood: Self

    /// Treasure of any kind.
    @Option("Treasure") public static var treasure: Self

    /// Magic to point at things.
    @Option("Wand") public static var wand: Self

    /// Vehicle that floats.
    @Option("Vehicle (Water)") public static var waterVehicle: Self

    /// Anything else.
    @Option("Other") public static var other: Self
}

extension ItemType: Comparable {
    /// Types are ordered by name, as in the books' lists of them.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
