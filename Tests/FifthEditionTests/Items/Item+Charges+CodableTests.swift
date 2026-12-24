//
//  Item+Charges+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ItemChargesCodableTests {
    @Test
    func `Charges with a roll to recharge`() throws {
        try testCodable(
            json: """
            {
                "charges": 7,
                "recharge": "dawn",
                "rechargeAmount": "{@dice 1d6 + 1}"
            }
            """,
            value: Item.Charges(maximum: 7, recharge: .dawn, rechargeAmount: .dice(.d6) + 1),
        )
    }

    @Test
    func `Charges that are rolled`() throws {
        try testCodable(
            json: """
            {
                "charges": "{@dice 1d4 - 1}"
            }
            """,
            value: Item.Charges(maximum: .dice(.d4) - 1),
        )
    }

    @Test
    func `All charges are regained`() throws {
        try testCodable(
            json: """
            {
                "charges": 3,
                "recharge": "restLong",
                "rechargeAmount": 3
            }
            """,
            value: Item.Charges(maximum: 3, recharge: .longRest, rechargeAmount: 3),
        )
    }

    @Test
    func `Unknown number of charges`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Item.Charges.self, from: Data(#"{"charges": "some"}"#.utf8))
        }
    }
}
