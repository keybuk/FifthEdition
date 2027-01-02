//
//  Species+MergingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct SpeciesMergingTests {
    static let elf = Species(
        name: "Elf",
        source: "PHB",
        page: 21,
        reprintedAs: ["Elf|XPHB"],
        sizes: [.medium],
        sizeEntry: "Medium (about 5–6 feet tall)",
        speeds: 30,
        abilityScoreIncreases: [AbilityScoreIncrease([.dexterity: 2])],
        senses: [.darkvision: 60],
        entries: [
            .entries(.init(name: "Darkvision", entries: ["You see in the dark."])),
            .entries(.init(name: "Trance", entries: ["You don't sleep."])),
        ],
        damageResistances: [.damage(.fire)],
        languageProficiencies: [Proficiencies([.common, .elvish])],
        skillProficiencies: [Proficiencies([.perception])],
        traits: [.improvedResting],
        soundClip: .path("races/elf.opus"),
    )

    @Test
    func `Subspecies adds to its species`() {
        let species = Self.elf.merging(Subspecies(
            name: "High",
            species: "Elf|PHB",
            source: "HB",
            abilityScoreIncreases: [AbilityScoreIncrease([.intelligence: 1])],
            entries: [.entries(.init(name: "Cantrip", entries: ["You know a cantrip."]))],
            skillProficiencies: [Proficiencies([.arcana])],
            traits: [.weaponProficiency],
        ))
        #expect(species.name == "Elf (High)")
        #expect(species.subspecies == "High|Elf|PHB|HB")
        #expect(species.source == "HB")
        #expect(species.page == nil)
        #expect(species.reprintedAs == [])
        #expect(species.sizes == [.medium])
        #expect(species.sizeEntry == Self.elf.sizeEntry)
        #expect(species.speeds == 30)
        #expect(species.abilityScoreIncreases == [AbilityScoreIncrease([.dexterity: 2, .intelligence: 1])])
        #expect(species.entries.map(\.name) == ["Darkvision", "Trance", "Cantrip"])
        #expect(species.damageResistances == [.damage(.fire)])
        #expect(species.languageProficiencies == Self.elf.languageProficiencies)
        #expect(species.skillProficiencies == [Proficiencies([.arcana, .perception])])
        #expect(species.traits == [.improvedResting, .weaponProficiency])
        #expect(species.soundClip == .path("races/elf.opus"))
    }

    @Test
    func `Subspecies replaces what it has a value for`() {
        let species = Self.elf.merging(Subspecies(
            name: "Wood",
            species: "Elf|PHB",
            source: "PHB",
            sizes: [.small],
            speeds: 35,
            senses: [.darkvision: 120],
            entries: [.entries(.init(name: "Superior Darkvision", entries: ["You see further."]))],
            replacedTraits: ["Superior Darkvision": "darkvision"],
        ))
        #expect(species.sizes == [.small])
        #expect(species.sizeEntry == nil)
        #expect(species.speeds == 35)
        #expect(species.senses == [.darkvision: 120])
        #expect(species.entries.map(\.name) == ["Superior Darkvision", "Trance"])
    }

    @Test
    func `Subspecies keeps text only for the stats that it leaves out`() {
        var elf = Self.elf
        elf.typeEntry = "Fey, or as you choose"
        elf.speedEntry = "30 feet, or 40 feet at night"
        elf.abilityScoreIncreaseEntry = "Dexterity by 2"

        var subspecies = Subspecies(name: "High", species: "Elf|PHB", source: "HB", entries: [])
        let same = elf.merging(subspecies)
        #expect(same.typeEntry == elf.typeEntry)
        #expect(same.speedEntry == elf.speedEntry)
        #expect(same.abilityScoreIncreaseEntry == elf.abilityScoreIncreaseEntry)

        subspecies.types = [.humanoid]
        subspecies.speeds = 35
        subspecies.abilityScoreIncreases = [AbilityScoreIncrease([.intelligence: 1])]
        let different = elf.merging(subspecies)
        #expect(different.typeEntry == nil)
        #expect(different.speedEntry == nil)
        #expect(different.abilityScoreIncreaseEntry == nil)

        subspecies.speedEntry = "35 feet, or 40 feet after level 10"
        #expect(elf.merging(subspecies).speedEntry == subspecies.speedEntry)
    }

    @Test
    func `Subspecies replaces the properties it says to`() {
        let species = Self.elf.merging(Subspecies(
            name: "Pallid",
            species: "Elf|PHB",
            source: "EGW",
            abilityScoreIncreases: [AbilityScoreIncrease([.wisdom: 2])],
            entries: [],
            replacedProperties: [.abilityScoreIncreases, .damageResistances, .skillProficiencies, .traits],
            languageProficiencies: [Proficiencies([.sylvan])],
        ))
        #expect(species.abilityScoreIncreases == [AbilityScoreIncrease([.wisdom: 2])])
        #expect(species.damageResistances == [])
        #expect(species.skillProficiencies == [])
        #expect(species.traits == [])
        #expect(species.languageProficiencies == [Proficiencies([.common, .elvish]), Proficiencies([.sylvan])])
    }

    @Test(arguments: [
        ("Elf", "High", "Elf (High)"),
        ("Elf (Zendikar)", "Joraga Nation", "Elf (Zendikar; Joraga Nation)"),
        ("Human", "Human", "Human"),
    ])
    func `Name has that of the subspecies`(name: String, subspecies: String, expected: String) {
        let species = Species(name: name, source: "HB", entries: [])
        let merged = species.merging(Subspecies(name: subspecies, species: species.uid, source: "HB", entries: []))
        #expect(merged.name == expected)
    }
}
