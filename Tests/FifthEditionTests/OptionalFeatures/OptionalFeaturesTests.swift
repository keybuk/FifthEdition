//
//  OptionalFeaturesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct OptionalFeaturesCodableTests {
    @Test
    func `Optional features with features and fluff`() throws {
        try testCodable(
            json: """
            {
                "optionalfeature": [
                    {
                        "name": "Careful Spell",
                        "source": "XPHB",
                        "featureType": [
                            "MM"
                        ],
                        "entries": [
                            "Protect creatures."
                        ]
                    }
                ],
                "optionalfeatureFluff": [
                    {
                        "name": "Careful Spell",
                        "source": "XPHB",
                        "entries": [
                            "Your friends will thank you."
                        ]
                    }
                ]
            }
            """,
            value: OptionalFeatures(
                [
                    OptionalFeature(
                        name: "Careful Spell",
                        source: "XPHB",
                        types: [.metamagic],
                        entries: ["Protect creatures."],
                    ),
                ],
                fluff: [Fluff(name: "Careful Spell", source: "XPHB", entries: ["Your friends will thank you."])],
            ),
        )
    }

    @Test
    func `Fluff can be a copy of other fluff in the file`() throws {
        let optionalFeatures = try JSONDecoder().decode(OptionalFeatures.self, from: Data("""
        {
            "optionalfeatureFluff": [
                {"name": "Careful Spell", "source": "XPHB", "_copy": {"name": "Careful Spell", "source": "PHB"}},
                {"name": "Careful Spell", "source": "PHB", "entries": ["Your friends will thank you."]}
            ]
        }
        """.utf8), configuration: [:])
        #expect(optionalFeatures.optionalFeatures.isEmpty)
        #expect(optionalFeatures.fluff.map(\.entries) == [
            ["Your friends will thank you."],
            ["Your friends will thank you."],
        ])
        #expect(optionalFeatures.fluff.map(\.copyOf) == ["Careful Spell|PHB", nil])
    }

    @Test
    func `Fluff that is a copy of fluff not in the file throws`() {
        #expect(throws: UnresolvedCopiesError([.optionalFeatureFluff: ["Careful Spell|PHB"]])) {
            try JSONDecoder().decode(OptionalFeatures.self, from: Data("""
            {
                "optionalfeatureFluff": [
                    {"name": "Careful Spell", "source": "XPHB", "_copy": {"name": "Careful Spell", "source": "PHB"}}
                ]
            }
            """.utf8), configuration: [:])
        }
    }
}
