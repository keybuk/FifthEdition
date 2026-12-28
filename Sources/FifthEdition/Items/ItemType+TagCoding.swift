//
//  ItemType+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension ItemType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(ItemType, String)] = [
        (.adventuringGear, "G"),
        (.airVehicle, "AIR"),
        (.ammunition, "A"),
        (.artisansTools, "AT"),
        (.artObject, "$A"),
        (.coinage, "$C"),
        (.explosive, "EXP"),
        (.firearmAmmunition, "AF"),
        (.foodAndDrink, "FD"),
        (.gamingSet, "GS"),
        (.gemstone, "$G"),
        (.genericVariant, "GV"),
        (.heavyArmor, "HA"),
        (.instrument, "INS"),
        (.landVehicle, "VEH"),
        (.lightArmor, "LA"),
        (.mediumArmor, "MA"),
        (.meleeWeapon, "M"),
        (.mount, "MNT"),
        (.potion, "P"),
        (.rangedWeapon, "R"),
        (.ring, "RG"),
        (.rod, "RD"),
        (.scroll, "SC"),
        (.shield, "S"),
        (.spaceVehicle, "SPC"),
        (.spellcastingFocus, "SCF"),
        (.tackAndHarness, "TAH"),
        (.tool, "T"),
        (.tradeBar, "TB"),
        (.tradeGood, "TG"),
        (.treasure, "$"),
        (.wand, "WD"),
        (.waterVehicle, "SHP"),
        (.other, "OTH"),
    ]
}

public extension ItemType {
    init(from decoder: any Decoder, configuration _: TagCodingConfiguration) throws {
        let container = try decoder.singleValueContainer()
        let tag = try container.decode(String.self)

        // Homebrew has types of its own, which are known only by their tag.
        self = Self.value(for: tag) ?? Self(rawValue: tag)
    }

    func encode(to encoder: any Encoder, configuration _: TagCodingConfiguration) throws {
        var container = encoder.singleValueContainer()
        try container.encode(Self.tag(for: self) ?? rawValue)
    }
}
