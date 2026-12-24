//
//  Item+Transport+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemTransportFormatStyleTests {
    @Test
    func `Mount`() {
        let formatted = Item.Transport(carryingCapacity: 480, speed: 60).formatted()
        #expect(formatted == "Speed 60 ft., Carrying Capacity 480 lb.")
    }

    @Test
    func `Ship`() {
        let formatted = Item.Transport(
            armorClass: 15,
            cargo: 150,
            crew: 80...80,
            damageThreshold: 20,
            hitPoints: 500,
            milesPerHour: 4.5,
            passengers: 1,
        ).formatted()
        #expect(formatted ==
            "Speed 4½ mph, Crew 80, 1 passenger, 150 tons of cargo, AC 15, HP 500, Damage Threshold 20")
    }

    @Test
    func `Vehicle with a small crew`() {
        let formatted = Item.Transport(cargo: 1, crew: 1...3, passengers: 6).formatted()
        #expect(formatted == "Crew 1–3, 6 passengers, 1 ton of cargo")
    }

    @Test
    func `Price of travel`() {
        let formatted = Item.Transport(shippingCost: 200, travelCost: 100).formatted(.itemTransport(case: .lowercased))
        #expect(formatted == "1 gp per mile per passenger, 2 gp per 100 pounds per mile")
    }
}
