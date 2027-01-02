//
//  BastionFacilities+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 01/02/27.
//

import Testing
@testable import FifthEdition

struct BastionFacilitiesDecodingConfigurationTests {
    @Test
    func `Configuration from editions holds no parents`() {
        let configuration = BastionFacilities.DecodingConfiguration(editions: ["PHB": .legacy])
        #expect(configuration.facilities.editions == ["PHB": .legacy])
        #expect(configuration.facilities.parents.isEmpty)
        #expect(configuration.fluff.parents.isEmpty)
    }
}
