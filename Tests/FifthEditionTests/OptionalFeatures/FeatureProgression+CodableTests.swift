//
//  FeatureProgression+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct FeatureProgressionCodableTests {
    @Test
    func `Progression of optional features gained immediately`() throws {
        try testCodable(
            json: """
            {
                "name": "Maneuvers",
                "featureType": [
                    "MV:B"
                ],
                "progression": {
                    "*": 2
                }
            }
            """,
            value: FeatureProgression<OptionalFeatureType>(
                "Maneuvers",
                types: [.battleMasterManeuver],
                gains: .immediately(2),
            ),
        )
    }

    @Test
    func `Progression of feats gained at levels`() throws {
        try testCodable(
            json: """
            {
                "name": "Fighting Style",
                "category": [
                    "FS"
                ],
                "progression": {
                    "2": 1,
                    "10": 1
                }
            }
            """,
            value: FeatureProgression<FeatCategory>(
                "Fighting Style",
                types: [.fightingStyle],
                gains: .atLevels([2: 1, 10: 1]),
            ),
        )
    }

    @Test
    func `Progression of a total at each level`() throws {
        try testCodable(
            json: """
            {
                "name": "Metamagic",
                "featureType": [
                    "MM"
                ],
                "progression": [
                    0,
                    0,
                    2
                ]
            }
            """,
            value: FeatureProgression<OptionalFeatureType>("Metamagic", types: [.metamagic], gains: .total([0, 0, 2])),
        )
    }

    @Test
    func `Progression with required features`() throws {
        let value = FeatureProgression<OptionalFeatureType>(
            "Elemental Disciplines",
            types: [.elementalDiscipline],
            gains: .atLevels([3: 2]),
            required: [3: ["Elemental Attunement|PHB"]],
        )
        let encodedJson = """
        {
            "name": "Elemental Disciplines",
            "featureType": [
                "ED"
            ],
            "progression": {
                "3": 2
            },
            "required": {
                "3": [
                    "Elemental Attunement|PHB"
                ]
            }
        }
        """
        try testCodable(json: encodedJson, value: value)

        // The features may also be given for every level.
        try testCodable(
            json: """
            {
                "name": "Elemental Disciplines",
                "featureType": [
                    "ED"
                ],
                "progression": {
                    "3": 2
                },
                "required": [
                    [],
                    [],
                    [
                        "Elemental Attunement"
                    ]
                ]
            }
            """,
            value: value,
            encodedJson: encodedJson,
        )
    }

    @Test
    func `Progression at an unknown level throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                FeatureProgression<OptionalFeatureType>.self,
                from: Data(#"{"name": "Metamagic", "featureType": ["MM"], "progression": {"three": 2}}"#.utf8),
            )
        }
    }
}
