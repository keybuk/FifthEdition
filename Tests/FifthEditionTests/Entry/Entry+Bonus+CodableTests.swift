//
//  Entry+Bonus+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryBonusCodableTests {
    @Test
    func `Bonus entries`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "bonus",
                    "value": 2
                },
                {
                    "type": "bonusSpeed",
                    "value": -10
                }
            ]
            """,
            value: [Entry.bonus(.init(value: 2)), Entry.bonusSpeed(.init(value: -10))],
        )
    }
}
