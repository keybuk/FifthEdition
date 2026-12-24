//
//  Species+LineageTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct SpeciesLineageTests {
    static let species = Species(name: "Fairy", source: "MPMM", lineage: .ravenloft, entries: ["You can fly."])

    @Test
    func `Lineage gives ability scores and languages`() {
        #expect(Self.species.printedAbilityScoreIncreases == Species.Lineage.ravenloft.abilityScoreIncreases)
        #expect(Self.species.printedAbilityScoreIncreases.count == 2)

        let entries = Self.species.printedEntries()
        #expect(entries.count == 2)
        #expect(entries.first == "You can fly.")
        #expect(entries.last?.name == "Languages")
    }

    @Test
    func `Lineage gives nothing that the species does`() {
        var species = Self.species
        species.abilityScoreIncreases = [AbilityScoreIncrease([.dexterity: 2])]
        species.languageProficiencies = [Proficiencies([.sylvan])]
        #expect(species.printedAbilityScoreIncreases == species.abilityScoreIncreases)
        #expect(species.printedEntries() == species.entries)
    }

    @Test
    func `Lineage gives nothing to a modern species`() {
        var species = Self.species
        species.edition = .modern
        #expect(species.printedAbilityScoreIncreases == [])
        #expect(species.printedEntries() == species.entries)
    }

    @Test
    func `Complete lineage gives nothing`() {
        var species = Self.species
        species.lineage = .complete
        #expect(species.printedAbilityScoreIncreases == [])
        #expect(species.printedEntries() == species.entries)
    }
}
