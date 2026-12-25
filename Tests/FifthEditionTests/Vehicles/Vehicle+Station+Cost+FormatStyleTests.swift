//
//  Vehicle+Station+Cost+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleStationCostFormatStyleTests {
    @Test
    func `Cost`() {
        let formatted = Vehicle.Station.Cost(.copper(5000)).formatted()
        #expect(formatted == "50 GP")
    }

    @Test
    func `Cost of nothing`() {
        let formatted = Vehicle.Station.Cost(note: "included in ship cost").formatted()
        #expect(formatted == "— (included in ship cost)")
    }

    @Test
    func `Costs`() {
        let formatted = [Vehicle.Station.Cost(.copper(5000), note: "ballista"), .init(.copper(500), note: "bolt")]
            .formatted(.vehicleStationCosts(memberStyle: .vehicleStationCost(cost: .itemCost(case: .lowercased))))
        #expect(formatted == "50 gp (ballista), 5 gp (bolt)")
    }
}
