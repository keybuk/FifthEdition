//
//  VehicleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleTests {
    @Test(arguments: [
        Vehicle.creature(Creature(name: "Test", source: "HB"), terrains: [.land]),
        .elementalAirship(ElementalAirship(name: "Test", source: "HB")),
        .infernalWarMachine(InfernalWarMachine(name: "Test", source: "HB")),
        .object(
            Object(name: "Test", source: "HB", type: .unknown),
            terrains: [.sea],
            capacity: .init(crew: 1),
            cargo: .tons(1),
            dimensions: .init(length: 10, width: 5),
        ),
        .ship(Ship(name: "Test", source: "HB")),
        .spelljammer(Spelljammer(name: "Test", source: "HB")),
    ])
    func `Properties are those of the content`(vehicle: Vehicle) {
        var vehicle = vehicle
        #expect(vehicle.name == "Test")
        #expect(vehicle.inferredEdition == .modern)

        let original = vehicle
        vehicle.name = "Changed"
        vehicle.page = 1000
        vehicle.reprintedAs = ["Test|HB2"]
        #expect(vehicle.name == "Changed")
        #expect(vehicle.page == 1000)
        #expect(vehicle.inferredEdition == .legacy)

        // Nothing else about the vehicle is changed.
        vehicle.name = "Test"
        vehicle.page = nil
        vehicle.reprintedAs = []
        #expect(vehicle == original)
    }
}
