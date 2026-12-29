//
//  Vehicle+Terrain+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleTerrainFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Terrain`() {
        let formatted = Vehicle.Terrain.sea.formatted()
        #expect(formatted == "Sea")
    }

    @Test
    func `Terrain in lowercase`() {
        let formatted = Vehicle.Terrain.sea.formatted(.vehicleTerrain(case: .lowercased))
        #expect(formatted == "sea")
    }

    @Test
    func `Terrains`() {
        let formatted = ([.space, .sea] as Set<Vehicle.Terrain>)
            .formatted(.vehicleTerrains(memberStyle: .vehicleTerrain(case: .lowercased)).locale(Self.locale))
        #expect(formatted == "sea and space")
    }
}
