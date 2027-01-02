//
//  WeaponMasteries+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

struct WeaponMasteriesCodableTests {
    @Test
    func `Weapons that the player chooses`() throws {
        try testCodable(
            json: """
            {
                "itemMasteries": [
                    {
                        "choose": {
                            "fromFilter": "type=simple weapon",
                            "count": 2
                        }
                    }
                ]
            }
            """,
            value: WeaponMasteries([.init(choice: .init(filter: "type=simple weapon", count: 2))]),
        )
    }

    @Test
    func `Weapons that the character has proficiency with`() throws {
        try testCodable(
            json: """
            {
                "itemMasteries": true,
                "itemMasteriesProgression": {
                    "1": 2,
                    "4": 3
                }
            }
            """,
            value: WeaponMasteries(progression: [1: 2, 4: 3]),
        )
    }

    @Test
    func `Any weapon that the character has proficiency with`() throws {
        try testCodable(
            json: """
            {
                "itemMasteries": true
            }
            """,
            value: WeaponMasteries(),
        )
    }

    @Test
    func `Number without the weapons`() throws {
        let json = #"{"itemMasteriesProgression": {"1": 2}}"#
        let masteries = try JSONDecoder().decode(WeaponMasteries.self, from: Data(json.utf8))
        #expect(masteries == WeaponMasteries(progression: [1: 2]))
    }

    @Test
    func `Anything else than the weapons throws`() {
        let json = #"{"itemMasteries": false}"#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(WeaponMasteries.self, from: Data(json.utf8))
        }
    }
}
