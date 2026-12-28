//
//  EncounterTablesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct EncounterTablesCodableTests {
    @Test
    func `Encounter tables with a group`() throws {
        try testCodable(
            json: """
            {
                "encounter": [
                    {
                        "name": "Arctic",
                        "source": "XGE",
                        "tables": []
                    }
                ]
            }
            """,
            value: EncounterTables([EncounterTableGroup(name: "Arctic", source: "XGE", tables: [])]),
        )
    }
}
