//
//  SpellSources+SpellSpecies+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Testing
@testable import FifthEdition

struct SpellSourcesSpellSpeciesCodableTests {
    @Test
    func `Species`() throws {
        try testCodable(
            json: """
            {
                "name": "Goblin",
                "source": "VGM"
            }
            """,
            value: SpellSources.SpellSpecies(name: "Goblin", source: "VGM"),
        )
    }

    @Test
    func `Subspecies`() throws {
        try testCodable(
            json: """
            {
                "name": "Elf (High)",
                "source": "HB",
                "baseName": "Elf",
                "baseSource": "PHB"
            }
            """,
            value: SpellSources.SpellSpecies(name: "Elf (High)", source: "HB", base: "Elf|PHB"),
        )
    }
}
