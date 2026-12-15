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
                condition: [
                    Condition.Rules(
                        name: "Blinded",
                        entries: ["A blinded creature can't see and automatically fails checks that require sight."],
                        source: "PHB",
                    ),
                ],
                disease: [
                    Disease.Rules(
                        name: "Cackle Fever",
                        entries: ["This disease targets humanoids, although gnomes are strangely immune."],
                        source: "DMG",
                    ),
                ],
                status: [
                    Status.Rules(
                        name: "Surprised",
                        entries: ["A surprised creature can't move or take an action on its first turn of the combat."],
                        source: "PHB",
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
            """.utf8))
        }
    }
}
