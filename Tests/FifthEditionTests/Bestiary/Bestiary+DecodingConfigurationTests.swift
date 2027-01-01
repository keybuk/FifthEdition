//
//  Bestiary+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

import Testing
@testable import FifthEdition

struct BestiaryDecodingConfigurationTests {
    @Test
    func `Configuration from editions holds no parents`() {
        let configuration = Bestiary.DecodingConfiguration(editions: ["MM": .legacy])
        #expect(configuration.creatures.editions == ["MM": .legacy])
        #expect(configuration.creatures.parents.isEmpty)
        #expect(configuration.fluff.parents.isEmpty)
    }
}
