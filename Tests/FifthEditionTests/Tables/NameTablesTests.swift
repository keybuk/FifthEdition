//
//  NameTablesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct NameTablesCodableTests {
    @Test
    func `Name tables with a group`() throws {
        try testCodable(
            json: """
            {
                "name": [
                    {
                        "name": "Dragonborn",
                        "source": "XGE",
                        "tables": []
                    }
                ]
            }
            """,
            value: NameTables([NameTableGroup(name: "Dragonborn", source: "XGE", tables: [])]),
        )
    }
}
