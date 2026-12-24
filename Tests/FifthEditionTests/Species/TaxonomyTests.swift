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
    func `Taxonomy with species`() throws {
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
                ]
            }
            """,
            value: [Species(name: "Orc", source: "VGM", entries: ["You are strong."])] as Taxonomy,
        )
    }
}
