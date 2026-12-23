//
//  Entry+Table+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryTableCodableTests {
    @Test
    func `Table entry`() throws {
        try testCodable(
            json: """
            {
                "type": "table",
                "caption": "Trinkets",
                "colLabels": [
                    "{@dice d4}",
                    {
                        "type": "cellHeader",
                        "entry": "Trinket",
                        "width": 2,
                        "style": "text-center"
                    }
                ],
                "colStyles": ["col-2 text-center", "col-10"],
                "rows": [
                    ["1", "A mummified goblin hand"],
                    {
                        "type": "row",
                        "style": "row-indent-first",
                        "row": ["2", "A piece of crystal"]
                    },
                    [
                        {
                            "type": "cell",
                            "roll": {
                                "min": 3,
                                "max": 4,
                                "pad": true
                            }
                        },
                        "A tiny doll"
                    ],
                    [
                        {
                            "type": "cell",
                            "roll": {
                                "exact": 5
                            }
                        },
                        {
                            "type": "cell",
                            "width": 2,
                            "entry": "A crystal ball"
                        }
                    ]
                ],
                "footnotes": ["{@note Roll again.}"],
                "isStriped": false,
                "name": "Trinkets"
            }
            """,
            value: Entry.table(.init(
                name: "Trinkets",
                caption: "Trinkets",
                isStriped: false,
                colLabels: [
                    .string("{@dice d4}"),
                    .header(.init(entry: "Trinket", width: 2, style: "text-center")),
                ],
                colStyles: ["col-2 text-center", "col-10"],
                rows: [
                    .cells(["1", "A mummified goblin hand"]),
                    .row(.init(style: .indentFirst, row: ["2", "A piece of crystal"])),
                    .cells([.tableCell(.init(roll: .range(min: 3, max: 4, pad: true))), "A tiny doll"]),
                    .cells([
                        .tableCell(.init(roll: .exact(5))),
                        .tableCell(.init(entry: "A crystal ball", width: 2)),
                    ]),
                ],
                footnotes: ["{@note Roll again.}"],
            )),
        )
    }

    @Test
    func `Table with label rows`() throws {
        try testCodable(
            json: """
            {
                "type": "table",
                "colLabelRows": [
                    [{"type": "cellHeader", "entry": "Group", "width": 2}],
                    ["A", "B"]
                ],
                "rowLabels": ["First"],
                "rowStyles": ["bold"],
                "rows": [["1", "2"]],
                "intro": ["Intro."],
                "outro": ["Outro."],
                "isNameGenerator": true,
                "style": "striped"
            }
            """,
            value: Entry.table(.init(
                intro: ["Intro."],
                outro: ["Outro."],
                isNameGenerator: true,
                style: "striped",
                colLabelRows: [
                    [.header(.init(entry: "Group", width: 2))],
                    [.string("A"), .string("B")],
                ],
                rowLabels: ["First"],
                rowStyles: ["bold"],
                rows: [.cells(["1", "2"])],
            )),
        )
    }

    @Test
    func `Table row entry`() throws {
        try testCodable(
            json: """
            {
                "type": "row",
                "style": "row-indent-first",
                "row": ["1", 2]
            }
            """,
            value: Entry.tableRow(.init(style: .indentFirst, row: ["1", 2])),
        )
    }
}
