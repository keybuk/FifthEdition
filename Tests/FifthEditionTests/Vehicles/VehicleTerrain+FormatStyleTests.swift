//
//  VehicleTerrain+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleTerrainFormatStyleTests {
    @Test
    func `Terrain`() {
        let formatted = VehicleTerrain.sea.formatted()
        #expect(formatted == "Sea")
    }

    @Test
    func `Terrain in lowercase`() {
        let formatted = VehicleTerrain.sea.formatted(.vehicleTerrain(case: .lowercased))
        #expect(formatted == "sea")
    }

    @Test
    func `Terrains`() {
        let formatted = ([.space, .sea] as Set<VehicleTerrain>)
            .formatted(.vehicleTerrains(memberStyle: .vehicleTerrain(case: .lowercased)))
        #expect(formatted == "sea and space")
    }
}
