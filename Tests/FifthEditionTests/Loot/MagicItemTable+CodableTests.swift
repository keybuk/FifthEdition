//
//  MagicItemTable+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct MagicItemTableCodableTests {
    @Test
    func `Table of magic items`() throws {
        try testCodable(
            json: """
            {
                "name": "Arcana - Common",
                "source": "XDMG",
                "page": 326,
                "type": "arcana.common",
                "table": [
                    {
                        "min": 1,
                        "max": 100,
                        "item": "{@item Potion of Climbing|XDMG}"
                    }
                ]
            }
            """,
            value: MagicItemTable(
                name: "Arcana - Common",
                source: "XDMG",
                page: 326,
                type: .themed(.arcana, .common),
                rows: [.init(rolls: 1...100, item: "{@item Potion of Climbing|XDMG}")],
            ),
        )
    }
}
