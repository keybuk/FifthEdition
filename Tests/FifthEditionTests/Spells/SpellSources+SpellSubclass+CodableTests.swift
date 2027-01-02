//
//  SpellSources+SpellSubclass+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Testing
@testable import FifthEdition

struct SpellSourcesSpellSubclassCodableTests {
    @Test
    func `Subclass with a choice`() throws {
        try testCodable(
            json: """
            {
                "class": {
                    "name": "Druid",
                    "source": "PHB"
                },
                "subclass": {
                    "name": "Circle of the Land",
                    "shortName": "Land",
                    "source": "PHB",
                    "subSubclass": "Arctic"
                }
            }
            """,
            value: SpellSources.SpellSubclass(
                name: "Circle of the Land",
                shortName: "Land",
                characterClass: .init(name: "Druid", source: "PHB"),
                source: "PHB",
                choice: "Arctic",
            ),
        )
    }

    @Test
    func `Subclass without a choice`() throws {
        try testCodable(
            json: """
            {
                "class": {
                    "name": "Wizard",
                    "source": "PHB",
                    "definedInSource": "TCE"
                },
                "subclass": {
                    "name": "School of Codfishing",
                    "shortName": "Codfishing",
                    "source": "HB"
                }
            }
            """,
            value: SpellSources.SpellSubclass(
                name: "School of Codfishing",
                shortName: "Codfishing",
                characterClass: .init(name: "Wizard", source: "PHB", addedIn: "TCE"),
                source: "HB",
            ),
        )
    }
}
