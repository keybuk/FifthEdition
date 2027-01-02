//
//  SpellSources+SpellOptionalFeature+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Testing
@testable import FifthEdition

struct SpellSourcesSpellOptionalFeatureCodableTests {
    @Test
    func `Optional feature`() throws {
        try testCodable(
            json: """
            {
                "name": "Pact of the Tome",
                "source": "PHB",
                "featureType": [
                    "PB"
                ]
            }
            """,
            value: SpellSources.SpellOptionalFeature(name: "Pact of the Tome", source: "PHB", types: [.pactBoon]),
        )
    }

    @Test
    func `Optional feature without a type`() throws {
        try testCodable(
            json: """
            {
                "name": "Draconic Heritage",
                "source": "HB"
            }
            """,
            value: SpellSources.SpellOptionalFeature(name: "Draconic Heritage", source: "HB"),
        )
    }
}
