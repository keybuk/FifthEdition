//
//  NameTableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct NameTableCodableTests {
    @Test
    func `Name table`() throws {
        try testCodable(
            json: """
            {
                "page": 175,
                "option": "Female",
                "diceExpression": "1d100",
                "table": [
                    {
                        "min": 1,
                        "max": 2,
                        "result": "Akra"
                    },
                    {
                        "min": 3,
                        "max": 0,
                        "result": "Aasathra"
                    }
                ]
            }
            """,
            value: NameTable(
                option: "Female",
                page: 175,
                dice: .dice(.d100),
                rows: [.init(rolls: 1...2, name: "Akra"), .init(rolls: 3...100, name: "Aasathra")],
            ),
        )
    }
}
