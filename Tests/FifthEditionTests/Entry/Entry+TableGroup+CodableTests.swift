//
//  Entry+TableGroup+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryTableGroupCodableTests {
    @Test
    func `Table group entry`() throws {
        try testCodable(
            json: """
            {
                "type": "tableGroup",
                "name": "Encounters",
                "tables": [
                    {
                        "type": "table",
                        "rows": [["1", "Orc"]]
                    }
                ]
            }
            """,
            value: Entry.tableGroup(.init(
                name: "Encounters",
                tables: [.init(rows: [.cells(["1", "Orc"])])],
            )),
        )
    }
}
