//
//  Item+TransportTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemTransportInItemTests {
    @Test
    func `Transport uses the keys of the item`() throws {
        try testCodable(
            json: """
            {
                "name": "Riding Horse",
                "source": "PHB",
                "speed": 60,
                "carryingCapacity": 480
            }
            """,
            value: Item(name: "Riding Horse", source: "PHB", transport: .init(carryingCapacity: 480, speed: 60)),
        )
    }
}
