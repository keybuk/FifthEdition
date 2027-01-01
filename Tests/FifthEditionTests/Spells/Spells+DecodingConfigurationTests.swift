//
//  Spells+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Testing
@testable import FifthEdition

struct SpellsDecodingConfigurationTests {
    @Test
    func `Configuration from editions holds no parents`() {
        let configuration = Spells.DecodingConfiguration(editions: ["MM": .legacy])
        #expect(configuration.spells.editions == ["MM": .legacy])
        #expect(configuration.spells.parents.isEmpty)
        #expect(configuration.fluff.parents.isEmpty)
    }
}
