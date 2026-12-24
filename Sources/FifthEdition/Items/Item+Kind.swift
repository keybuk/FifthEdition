//
//  Item+Kind.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Item {
    /// Kind of thing that an item is.
    ///
    /// An item can be several kinds of thing. Those that aren't printed say which magic can be put on a mundane
    /// item, so a longsword is both a ``sword`` and a ``weapon``.
    enum Kind: String, CaseIterable, Codable, Sendable {
        /// Ammunition, as opposed to a weapon that shoots it.
        case ammunition = "ammo"

        /// Armor, but not a shield.
        case armor

        /// Arrow for a bow.
        case arrow

        /// Axe of any size.
        case axe

        /// Needle for a blowgun.
        case blowgunNeedle = "needleBlowgun"

        /// Bolt for a crossbow.
        case bolt

        /// Bow of any size, but not a crossbow.
        case bow

        /// Club of any size.
        case club

        /// Crossbow of any size.
        case crossbow

        /// Dagger.
        case dagger

        /// Energy cell for a futuristic firearm.
        case energyCell = "cellEnergy"

        /// Firearm of any age.
        case firearm

        /// Bullet for a firearm.
        case firearmBullet = "bulletFirearm"

        /// Glaive.
        case glaive

        /// Halberd.
        case halberd

        /// Hammer of any size.
        case hammer

        /// Lance.
        case lance

        /// Mace.
        case mace

        /// Net.
        case net

        /// Poison.
        case poison

        /// Weapon with a long reach.
        case polearm

        /// Rapier.
        case rapier

        /// Bullet for a sling.
        case slingBullet = "bulletSling"

        /// Spear.
        case spear

        /// Staff, which can also be used as a quarterstaff unless it says otherwise.
        case staff

        /// Sword of any size.
        case sword

        /// Magic tattoo.
        case tattoo

        /// Weapon of any kind.
        case weapon

        /// Whip.
        case whip

        /// Wondrous item, which is magic of no other type.
        case wondrous
    }
}
