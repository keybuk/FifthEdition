//
//  TableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct TableCodableTests {
    @Test
    func `Table with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Major Adaptations",
                "source": "GGR",
                "page": 210,
                "srd": true,
                "basicRules": true,
                "legacy": true,
                "otherSources": [
                    {
                        "source": "AitFR-DN",
                        "page": 14
                    }
                ],
                "referenceSources": [
                    "XGE"
                ],
                "reprintedAs": [
                    "Major Adaptations|XGE"
                ],
                "chapter": {
                    "name": "Treasures",
                    "ordinal": {
                        "type": "chapter",
                        "identifier": 5
                    },
                    "index": 6
                },
                "parentEntity": {
                    "prop": "subclass",
                    "uid": "Wild Magic|Barbarian|XPHB|HB"
                },
                "caption": "Major Adaptations",
                "colLabels": [
                    "d8",
                    "Major Adaptation"
                ],
                "colStyles": [
                    "col-2 text-center",
                    "col-10"
                ],
                "rows": [
                    [
                        "1",
                        "Grasping Tentacles"
                    ],
                    [
                        "2",
                        "Luminous Skin"
                    ]
                ]
            }
            """,
            value: Table(
                name: "Major Adaptations",
                source: "GGR",
                page: 210,
                srd: .present,
                basicRules: .present,
                isLegacy: true,
                otherSources: [.init("AitFR-DN", page: 14)],
                referenceSources: ["XGE"],
                reprintedAs: ["Major Adaptations|XGE"],
                chapter: Table.Chapter(
                    name: "Treasures",
                    ordinal: .chapter(5),
                    index: 6,
                ),
                parent: .subclass("Wild Magic|Barbarian|XPHB|HB"),
                content: .table(Entry.Table(
                    caption: "Major Adaptations",
                    colLabels: [.string("d8"), .string("Major Adaptation")],
                    colStyles: ["col-2 text-center", "col-10"],
                    rows: [
                        .cells(["1", "Grasping Tentacles"]),
                        .cells(["2", "Luminous Skin"]),
                    ],
                )),
            ),
        )
    }

    @Test
    func `Table from the 2024 rules`() throws {
        try testCodable(
            json: """
            {
                "name": "Damage Types",
                "source": "XPHB",
                "page": 28,
                "srd52": true,
                "basicRules2024": true,
                "rows": [
                    [
                        "Acid",
                        "Corrosive liquids, digestive enzymes"
                    ]
                ]
            }
            """,
            value: Table(
                name: "Damage Types",
                source: "XPHB",
                page: 28,
                srd52: .present,
                basicRules2024: .present,
                content: .table(Entry.Table(
                    rows: [
                        .cells(["Acid", "Corrosive liquids, digestive enzymes"]),
                    ],
                )),
            ),
        )
    }

    @Test
    func `Table with type`() throws {
        try testCodable(
            json: """
            {
                "type": "table",
                "name": "Damage Types",
                "source": "PHB",
                "rows": [
                    [
                        "Acid",
                        "Corrosive liquids, digestive enzymes"
                    ]
                ]
            }
            """,
            value: Table(
                name: "Damage Types",
                source: "PHB",
                content: .table(Entry.Table(
                    rows: [
                        .cells(["Acid", "Corrosive liquids, digestive enzymes"]),
                    ],
                )),
            ),
            encodedJson: """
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
            """,
        )
    }

    @Test
    func `Table group`() throws {
        try testCodable(
            json: """
            {
                "type": "tableGroup",
                "name": "Deities of Eberron",
                "source": "PHB",
                "page": 293,
                "tables": [
                    {
                        "type": "table",
                        "caption": "The Sovereign Host",
                        "colLabels": [
                            "Deity",
                            "Alignment"
                        ],
                        "rows": [
                            [
                                "Arawai, goddess of fertility",
                                "NG"
                            ]
                        ]
                    }
                ]
            }
            """,
            value: Table(
                name: "Deities of Eberron",
                source: "PHB",
                page: 293,
                content: .tableGroup([
                    Entry.Table(
                        caption: "The Sovereign Host",
                        colLabels: [.string("Deity"), .string("Alignment")],
                        rows: [
                            .cells(["Arawai, goddess of fertility", "NG"]),
                        ],
                    ),
                ]),
            ),
        )
    }

    @Test
    func `Table without rows throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Table.self, from: Data("""
            {
                "name": "Damage Types",
                "source": "PHB"
            }
            """.utf8))
        }
    }

    @Test
    func `Table group without tables throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Table.self, from: Data("""
            {
                "type": "tableGroup",
                "name": "Deities of Eberron",
                "source": "PHB"
            }
            """.utf8))
        }
    }
}
