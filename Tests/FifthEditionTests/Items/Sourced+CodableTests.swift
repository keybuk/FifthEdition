//
//  Sourced+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct SourcedCodableTests {
    @Test
    func `Value from the Player's Handbook`() throws {
        try testCodable(json: "\"M\"", value: Sourced(ItemType.meleeWeapon))
    }

    @Test
    func `Value from another source`() throws {
        try testCodable(json: "\"M|XPHB\"", value: Sourced(ItemType.meleeWeapon, source: "XPHB"))
    }

    @Test
    func `Value with a note`() throws {
        try testCodable(
            json: """
            {
                "uid": "2H|XPHB",
                "note": "unless mounted"
            }
            """,
            value: Sourced(ItemProperty.twoHanded, source: "XPHB", note: "unless mounted"),
        )
    }
}
