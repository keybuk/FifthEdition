//
//  NameTableGroup+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct NameTableGroupCodableTests {
    @Test
    func `Name table group`() throws {
        try testCodable(
            json: """
            {
                "name": "Dragonborn",
                "source": "XGE",
                "page": 175,
                "legacy": true,
                "tables": [
                    {
                        "option": "Clan",
                        "table": [
                            {
                                "min": 1,
                                "max": 6,
                                "result": "Akambherylliax"
                            }
                        ]
                    }
                ]
            }
            """,
            value: NameTableGroup(
                name: "Dragonborn",
                source: "XGE",
                page: 175,
                isLegacy: true,
                tables: [.init(option: "Clan", rows: [.init(rolls: 1...6, name: "Akambherylliax")])],
            ),
        )
    }
}
