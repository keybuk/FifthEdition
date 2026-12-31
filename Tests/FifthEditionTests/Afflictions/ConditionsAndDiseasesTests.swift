//
//  ConditionsAndDiseasesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ConditionsAndDiseasesCodableTests {
    @Test
    func `Conditions, diseases, and statuses`() throws {
        try testCodable(
            json: """
            {
                "condition": [
                    {
                        "name": "Blinded",
                        "source": "PHB",
                        "entries": [
                            "A blinded creature can't see and automatically fails checks that require sight."
                        ]
                    }
                ],
                "disease": [
                    {
                        "name": "Cackle Fever",
                        "source": "DMG",
                        "entries": [
                            "This disease targets humanoids, although gnomes are strangely immune."
                        ]
                    }
                ],
                "status": [
                    {
                        "name": "Surprised",
                        "source": "PHB",
                        "entries": [
                            "A surprised creature can't move or take an action on its first turn of the combat."
                        ]
                    }
                ]
            }
            """,
            value: ConditionsAndDiseases(
                conditions: [
                    Condition.Rules(
                        name: "Blinded",
                        source: "PHB",
                        entries: ["A blinded creature can't see and automatically fails checks that require sight."],
                    ),
                ],
                diseases: [
                    Disease.Rules(
                        name: "Cackle Fever",
                        source: "DMG",
                        entries: ["This disease targets humanoids, although gnomes are strangely immune."],
                    ),
                ],
                statuses: [
                    Status.Rules(
                        name: "Surprised",
                        source: "PHB",
                        entries: ["A surprised creature can't move or take an action on its first turn of the combat."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Missing collection throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(ConditionsAndDiseases.self, from: Data("""
            {
                "condition": [],
                "disease": []
            }
            """.utf8), configuration: [:])
        }
    }
}
