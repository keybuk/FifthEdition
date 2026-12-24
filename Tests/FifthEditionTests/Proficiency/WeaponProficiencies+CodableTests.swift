//
//  WeaponProficiencies+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct WeaponProficienciesCodableTests {
    @Test
    func `Categories`() throws {
        try testCodable(
            json: """
            {
                "simple": true,
                "martial": true,
                "firearms": true,
                "improvised": true
            }
            """,
            value: WeaponProficiencies([.category(.simple), .category(.martial), .firearms, .improvised]),
        )
    }

    @Test
    func `Weapons`() throws {
        try testCodable(
            json: """
            {
                "longsword|phb": true,
                "shortbow|phb": true
            }
            """,
            value: WeaponProficiencies([.weapon("Longsword|PHB"), .weapon("Shortbow|PHB")]),
        )
    }

    @Test
    func `Weapons matching a filter`() throws {
        try testCodable(
            json: """
            {
                "all": {
                    "fromFilter": "type=martial weapon|property=light"
                }
            }
            """,
            value: WeaponProficiencies([.matching(filter: "type=martial weapon|property=light")]),
        )
    }

    @Test
    func `Choice of weapons`() throws {
        try testCodable(
            json: """
            {
                "choose": {
                    "fromFilter": "type=martial weapon",
                    "count": 4
                }
            }
            """,
            value: WeaponProficiencies(choice: .init(filter: "type=martial weapon", count: 4)),
        )
    }

    @Test
    func `Unknown category throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(WeaponProficiencies.self, from: Data(#"{"exotic": true}"#.utf8))
        }
    }
}
