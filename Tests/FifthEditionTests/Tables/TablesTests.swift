//
//  TablesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Testing
@testable import FifthEdition

struct TablesCodableTests {
    @Test
    func `Tables with tables`() throws {
        try testCodable(
            json: """
            {
                "table": [
                    {
                        "name": "Damage Types",
                        "source": "PHB",
                        "page": 196,
                        "rows": [
                            [
                                "Acid",
                                "Corrosive liquids, digestive enzymes"
                            ]
                        ]
                    }
                ]
            }
            """,
            value: Tables(
                [
                    Table(
                        name: "Damage Types",
                        source: "PHB",
                        page: 196,
                        content: .table(Entry.Table(
                            rows: [
                                .cells(["Acid", "Corrosive liquids, digestive enzymes"]),
                            ],
                        )),
                    ),
                ],
            ),
        )
    }

    @Test
    func `Tables with meta block`() throws {
        try testCodable(
            json: """
            {
                "_meta": {
                    "dependencies": {
                        "table": [
                            "PHB"
                        ]
                    }
                },
                "table": [
                    {
                        "name": "Damage Types",
                        "source": "PHB",
                        "rows": [
                            [
                                "Acid",
                                "Corrosive liquids, digestive enzymes"
                            ]
                        ]
                    }
                ]
            }
            """,
            value: Tables(
                [
                    Table(
                        name: "Damage Types",
                        source: "PHB",
                        content: .table(Entry.Table(
                            rows: [
                                .cells(["Acid", "Corrosive liquids, digestive enzymes"]),
                            ],
                        )),
                    ),
                ],
                meta: Meta(
                    dependencies: [.table: ["PHB"]],
                ),
            ),
        )
    }

    @Test
    func `Tables from array literal`() {
        let table = Table(
            name: "Damage Types",
            source: "PHB",
            content: .table(Entry.Table(
                rows: [
                    .cells(["Acid", "Corrosive liquids, digestive enzymes"]),
                ],
            )),
        )
        let tables: Tables = [table]
        #expect(tables.tables == [table])
        #expect(tables.meta == nil)
    }
}
