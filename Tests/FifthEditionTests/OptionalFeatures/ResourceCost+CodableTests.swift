//
//  ResourceCost+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ResourceCostCodableTests {
    @Test
    func `Cost of one`() throws {
        try testCodable(
            json: """
            {
                "name": "Superiority Die"
            }
            """,
            value: ResourceCost("Superiority Die"),
        )
    }

    @Test
    func `Cost of an amount`() throws {
        try testCodable(
            json: """
            {
                "name": "Sorcery Point",
                "amount": 2
            }
            """,
            value: ResourceCost("Sorcery Point", amount: 2...2),
        )
    }

    @Test
    func `Cost of a stated one`() throws {
        try testCodable(
            json: """
            {
                "name": "Sorcery Point",
                "amount": 1
            }
            """,
            value: ResourceCost("Sorcery Point"),
            encodedJson: """
            {
                "name": "Sorcery Point"
            }
            """,
        )
    }

    @Test
    func `Cost of a range`() throws {
        try testCodable(
            json: """
            {
                "name": "Sorcery Point",
                "amountMin": 1,
                "amountMax": 9
            }
            """,
            value: ResourceCost("Sorcery Point", amount: 1...9),
        )
    }

    @Test
    func `Range that ends before it starts throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                ResourceCost.self,
                from: Data(#"{"name": "Sorcery Point", "amountMin": 9, "amountMax": 1}"#.utf8),
            )
        }
    }
}
