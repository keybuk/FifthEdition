//
//  Entry+List+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryListCodableTests {
    @Test
    func `List entry`() throws {
        try testCodable(
            json: """
            {
                "type": "list",
                "style": "list-hang-notitle",
                "columns": 2,
                "start": 3,
                "items": [
                    "Plain item",
                    {
                        "type": "item",
                        "name": "Named",
                        "entry": "Item with entry."
                    },
                    {
                        "type": "item",
                        "name": "Multiple",
                        "entries": ["First.", "Second."],
                        "nameDot": false
                    },
                    {
                        "type": "itemSub",
                        "name": "Sub",
                        "entry": "Sub item."
                    },
                    {
                        "type": "itemSpell",
                        "name": "1st level (4 slots):",
                        "entry": "{@spell magic missile}"
                    }
                ]
            }
            """,
            value: Entry.list(.init(
                items: [
                    "Plain item",
                    .item(.init(name: "Named", entry: "Item with entry.")),
                    .item(.init(name: "Multiple", entries: ["First.", "Second."], nameDot: false)),
                    .itemSub(.init(name: "Sub", entry: "Sub item.")),
                    .itemSpell(.init(name: "1st level (4 slots):", entry: "{@spell magic missile}")),
                ],
                style: .hangNoTitle,
                columns: 2,
                start: 3,
            )),
        )
    }
}
