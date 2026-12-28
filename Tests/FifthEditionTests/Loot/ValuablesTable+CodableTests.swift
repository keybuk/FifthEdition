//
//  ValuablesTable+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Testing
@testable import FifthEdition

struct ValuablesTableCodableTests {
    @Test
    func `Table of gemstones`() throws {
        try testCodable(
            json: """
            {
                "name": "10 gp Gemstones",
                "source": "DMG",
                "page": 134,
                "reprintedAs": [
                    "10 GP Gemstones|XDMG"
                ],
                "type": 10,
                "table": [
                    "{@item Azurite} (opaque mottled deep blue)"
                ]
            }
            """,
            value: ValuablesTable(
                name: "10 gp Gemstones",
                source: "DMG",
                page: 134,
                reprintedAs: ["10 GP Gemstones|XDMG"],
                value: 10,
                rows: ["{@item Azurite} (opaque mottled deep blue)"],
            ),
        )
    }
}
