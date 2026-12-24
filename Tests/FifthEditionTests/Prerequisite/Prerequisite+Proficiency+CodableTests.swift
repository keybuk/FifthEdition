//
//  Prerequisite+Proficiency+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PrerequisiteProficiencyCodableTests {
    @Test
    func `Armor`() throws {
        try testCodable(
            json: """
            {
                "armor": "medium"
            }
            """,
            value: Prerequisite.Proficiency.armor(.medium),
        )
    }

    @Test
    func `Any skill`() throws {
        try testCodable(
            json: """
            {
                "skill": true
            }
            """,
            value: Prerequisite.Proficiency.skills([]),
        )
    }

    @Test
    func `Skills`() throws {
        try testCodable(
            json: """
            {
                "skill": [
                    "medicine",
                    "religion"
                ]
            }
            """,
            value: Prerequisite.Proficiency.skills([.medicine, .religion]),
        )
    }

    @Test
    func `Any tool`() throws {
        try testCodable(
            json: """
            {
                "tool": true
            }
            """,
            value: Prerequisite.Proficiency.tools([]),
        )
    }

    @Test
    func `Tools`() throws {
        try testCodable(
            json: """
            {
                "tool": [
                    "painter's supplies"
                ]
            }
            """,
            value: Prerequisite.Proficiency.tools([.paintersSupplies]),
        )
    }

    @Test
    func `Any one weapon`() throws {
        try testCodable(
            json: """
            {
                "weapon": "martial"
            }
            """,
            value: Prerequisite.Proficiency.weapon(.martial),
        )
    }

    @Test
    func `Every weapon`() throws {
        try testCodable(
            json: """
            {
                "weaponGroup": "martial"
            }
            """,
            value: Prerequisite.Proficiency.weapons(.martial),
        )
    }

    @Test
    func `Unknown proficiency throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Prerequisite.Proficiency.self, from: Data(#"{"basketry": true}"#.utf8))
        }
    }
}
