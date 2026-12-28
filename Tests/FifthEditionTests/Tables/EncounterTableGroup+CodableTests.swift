//
//  EncounterTableGroup+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct EncounterTableGroupCodableTests {
    @Test
    func `Encounter table group`() throws {
        try testCodable(
            json: """
            {
                "name": "Sigil",
                "source": "SatO",
                "tables": [
                    {
                        "captionSuffix": "Undersigil",
                        "diceExpression": "1d6",
                        "table": [
                            {
                                "min": 1,
                                "max": 6,
                                "result": "A cranium rat"
                            }
                        ]
                    }
                ],
                "page": 32
            }
            """,
            value: EncounterTableGroup(
                name: "Sigil",
                source: "SatO",
                page: 32,
                tables: [
                    .init(
                        captionSuffix: "Undersigil",
                        dice: .dice(.d6),
                        rows: [.init(rolls: 1...6, encounter: "A cranium rat")],
                    ),
                ],
            ),
        )
    }
}
