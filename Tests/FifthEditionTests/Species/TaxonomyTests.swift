//
//  TaxonomyTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct TaxonomyCodableTests {
    @Test
    func `Taxonomy with species and subspecies`() throws {
        try testCodable(
            json: """
            {
                "race": [
                    {
                        "name": "Orc",
                        "source": "VGM",
                        "entries": [
                            "You are strong."
                        ]
                    }
                ],
                "subrace": [
                    {
                        "name": "Hill",
                        "source": "PHB",
                        "raceName": "Dwarf",
                        "raceSource": "PHB",
                        "entries": [
                            "You are wise."
                        ]
                    }
                ]
            }
            """,
            value: Taxonomy(
                species: [Species(name: "Orc", source: "VGM", entries: ["You are strong."])],
                subspecies: [Subspecies(name: "Hill", species: "Dwarf|PHB", source: "PHB", entries: ["You are wise."])],
            ),
        )
    }
}
