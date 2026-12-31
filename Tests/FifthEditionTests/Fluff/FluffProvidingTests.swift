//
//  FluffProvidingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

import Testing
@testable import FifthEdition

struct FluffProvidingTests {
    @Test
    func `Fluff of a creature is found by its own identifier`() {
        let creature = Creature(name: "Goblin", source: "MM")
        #expect(creature.fluffIdentifiers == [FluffIdentifier("Goblin", source: "MM")])
    }

    @Test
    func `Fluff of a version is also found by the creature it is a version of`() {
        let creature = Creature(name: "Shadow Mastiff Alpha", source: "MPMM", versionOf: "Shadow Mastiff|MPMM")
        #expect(creature.fluffIdentifiers == [
            FluffIdentifier("Shadow Mastiff Alpha", source: "MPMM"),
            FluffIdentifier("Shadow Mastiff", source: "MPMM"),
        ])
    }

    @Test
    func `Fluff of a subclass is found by its short name and class`() {
        let subclass = Subclass(
            name: "Path of the Berserker",
            shortName: "Berserker",
            source: "XPHB",
            versionOf: "Berserker|Barbarian|PHB|XPHB",
            characterClass: "Barbarian|XPHB",
        )
        #expect(subclass.fluffIdentifiers == ["Berserker|Barbarian|XPHB|XPHB", "Berserker|Barbarian|PHB|XPHB"])
    }

    @Test
    func `Fluff of a version of a class is also found by the class`() {
        let characterClass = CharacterClass(name: "Bard (Variant)", source: "HB", versionOf: "Bard|HB")
        #expect(characterClass.fluffIdentifiers == ["Bard (Variant)|HB", "Bard|HB"])
    }

    @Test
    func `Fluff of a spell is found by its name and source`() {
        let spell = Spell(
            name: "Fireball",
            source: "XPHB",
            level: 3,
            school: .evocation,
            castingTime: [ActivationTime(.action, number: 1)],
            range: EffectRange(.point, distance: .feet(150)),
            duration: [EffectDuration(.instant)],
            entries: [],
        )
        #expect(Spell.fluffEntity == .spellFluff)
        #expect(spell.fluffIdentifiers == ["Fireball|XPHB"])
    }

    @Test
    func `Fluff of a magic item is also found by its variant`() {
        let item = Item(name: "Vicious Longsword", source: "XDMG", magicVariant: "Vicious Weapon|XDMG")
        #expect(item.fluffIdentifiers == ["Vicious Longsword|XDMG", "Vicious Weapon|XDMG"])
    }

    @Test
    func `Magic variant has the fluff of what it gives to items`() {
        var variant = MagicVariant(
            requirements: [],
            inherited: Item(name: "Vicious Weapon", source: "XDMG", hasFluffImages: true),
        )
        #expect(MagicVariant.fluffEntity == .itemFluff)
        #expect(variant.fluffIdentifiers == ["Vicious Weapon|XDMG"])
        #expect(variant.hasFluffImages)

        variant.hasFluff = true
        #expect(variant.inherited.hasFluff)
    }

    @Test(arguments: [
        ("High|Elf|PHB|PHB", ["Elf (High)|PHB", "High|PHB"]),
        ("Joraga Nation|Elf (Zendikar)|PSZ|PSZ", ["Elf (Zendikar; Joraga Nation)|PSZ", "Joraga Nation|PSZ"]),
        ("Dragonborn|Dragonborn|PHB|PHB", ["Dragonborn|PHB"]),
    ] as [(Subspecies.Identifier, [FluffIdentifier])])
    func `Fluff of a subspecies is found by its name with that of the species`(
        identifier: Subspecies.Identifier,
        expected: [FluffIdentifier],
    ) {
        let subspecies = Subspecies(name: identifier.name, species: identifier.species, source: identifier.source)
        #expect(subspecies.fluffIdentifiers == expected)
    }

    @Test
    func `Fluff of a species with a subspecies is that of the subspecies`() {
        let species = Species(name: "Elf", source: "PHB")
        let merged = species.merging(Subspecies(name: "High", species: "Elf|PHB", source: "PHB"))
        #expect(merged.fluffIdentifiers == ["Elf (High)|PHB", "High|PHB"])
    }

    @Test
    func `Fluff of a version of a subspecies is also found by the subspecies`() {
        let species = Species(
            name: "Dragonborn (Ravenite; Black)",
            source: "EGW",
            versionOf: "Ravenite|EGW",
            subspecies: "Ravenite|Dragonborn|PHB|EGW",
        )
        #expect(species.fluffIdentifiers == [
            "Dragonborn (Ravenite; Black)|EGW",
            "Dragonborn (Ravenite)|EGW",
            "Ravenite|EGW",
        ])
    }

    @Test
    func `Fluff of a version of a species is also found by the species`() {
        let species = Species(name: "Elf (Drow)", source: "HB", versionOf: "Elf|HB")
        #expect(species.fluffIdentifiers == ["Elf (Drow)|HB", "Elf|HB"])
    }

    @Test
    func `Fluff of a version of a feat is also found by the feat`() {
        let feat = Feat(name: "Magic Initiate (Cleric)", source: "XPHB", versionOf: "Magic Initiate|XPHB")
        #expect(feat.fluffIdentifiers == ["Magic Initiate (Cleric)|XPHB", "Magic Initiate|XPHB"])
    }

    @Test
    func `Vehicle has the fluff of a vehicle, whatever describes it`() {
        var vehicle = Vehicle.creature(Creature(name: "Demon Grinder", source: "BGDIA", hasFluff: true))
        #expect(Vehicle.fluffEntity == .vehicleFluff)
        #expect(vehicle.fluffIdentifiers == ["Demon Grinder|BGDIA"])
        #expect(vehicle.hasFluff)
        #expect(!vehicle.hasFluffImages)

        vehicle.hasFluffImages = true
        #expect(vehicle.hasFluffImages)
    }
}
