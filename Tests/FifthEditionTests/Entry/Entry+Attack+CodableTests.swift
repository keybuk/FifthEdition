//
//  Entry+Attack+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Testing
@testable import FifthEdition

struct EntryAttackCodableTests {
    @Test
    func `Attack entry`() throws {
        try testCodable(
            json: """
            {
                "type": "attack",
                "name": "Scimitar",
                "attackType": "MW",
                "attackEntries": ["{@hit 4} to hit, reach 5 ft., one target."],
                "hitEntries": ["5 ({@damage 1d6 + 2}) slashing damage."]
            }
            """,
            value: Entry.attack(.init(
                name: "Scimitar",
                attackType: .melee,
                attackEntries: ["{@hit 4} to hit, reach 5 ft., one target."],
                hitEntries: ["5 ({@damage 1d6 + 2}) slashing damage."],
            )),
        )
    }
}
