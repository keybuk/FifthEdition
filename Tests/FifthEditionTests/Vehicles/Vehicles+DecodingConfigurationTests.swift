//
//  Vehicles+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Testing
@testable import FifthEdition

struct VehiclesDecodingConfigurationTests {
    @Test
    func `Configuration from editions holds no parents`() {
        let configuration = Vehicles.DecodingConfiguration(editions: ["PHB": .legacy])
        #expect(configuration.vehicles.editions == ["PHB": .legacy])
        #expect(configuration.vehicles.parents.isEmpty)
        #expect(configuration.upgrades.editions == ["PHB": .legacy])
        #expect(configuration.upgrades.parents.isEmpty)
        #expect(configuration.fluff.parents.isEmpty)
    }
}
