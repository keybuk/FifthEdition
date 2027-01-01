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
    func `Conditions, diseases, statuses, and fluff`() throws {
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
                ],
                "conditionFluff": [
                    {
                        "name": "Blinded",
                        "source": "PHB",
                        "entries": [
                            "It went dark."
                        ]
                    }
                ],
                "diseaseFluff": [
                    {
                        "name": "Cackle Fever",
                        "source": "DMG",
                        "entries": [
                            "It's no laughing matter."
                        ]
                    }
                ],
                "statusFluff": [
                    {
                        "name": "Surprised",
                        "source": "PHB",
                        "entries": [
                            "Nobody expected it."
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
                conditionFluff: [Fluff(name: "Blinded", source: "PHB", entries: ["It went dark."])],
                diseaseFluff: [Fluff(name: "Cackle Fever", source: "DMG", entries: ["It's no laughing matter."])],
                statusFluff: [Fluff(name: "Surprised", source: "PHB", entries: ["Nobody expected it."])],
            ),
        )
    }

    @Test
    func `Fluff with meta block`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "internalCopies": [
                        "conditionFluff"
                    ]
                },
                "condition": [],
                "disease": [],
                "status": [],
                "conditionFluff": [
                    {
                        "name": "Blinded",
                        "source": "PHB"
                    }
                ],
                "diseaseFluff": [],
                "statusFluff": []
            }
            """,
            value: ConditionsAndDiseases(
                conditionFluff: [Fluff(name: "Blinded", source: "PHB")],
                meta: Meta(internalCopies: [.conditionFluff]),
            ),
        )
    }

    @Test
    func `Collections that the file doesn't have are empty`() throws {
        let conditions = try JSONDecoder().decode(
            ConditionsAndDiseases.self,
            from: Data(#"{"conditionFluff": [{"name": "Blinded", "source": "PHB"}]}"#.utf8),
            configuration: [:],
        )
        #expect(conditions == ConditionsAndDiseases(conditionFluff: [Fluff(name: "Blinded", source: "PHB")]))
    }

    @Test
    func `Copies of fluff that are missing are listed by kind`() {
        #expect(throws: UnresolvedCopiesError([.conditionFluff: ["Blinded|PHB"], .statusFluff: ["Surprised|PHB"]])) {
            try JSONDecoder().decode(ConditionsAndDiseases.self, from: Data("""
            {
                "conditionFluff": [
                    {"name": "Blinded", "source": "XPHB", "_copy": {"name": "Blinded", "source": "PHB"}}
                ],
                "statusFluff": [
                    {"name": "Surprised", "source": "XPHB", "_copy": {"name": "Surprised", "source": "PHB"}}
                ]
            }
            """.utf8), configuration: [:])
        }
    }
}
