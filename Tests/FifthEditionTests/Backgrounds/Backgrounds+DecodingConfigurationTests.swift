//
//  Backgrounds+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 01/01/27.
//

import Testing
@testable import FifthEdition

struct BackgroundsDecodingConfigurationTests {
    @Test
    func `Configuration from editions holds no parents`() {
        let configuration = Backgrounds.DecodingConfiguration(editions: ["PHB": .legacy])
        #expect(configuration.backgrounds.editions == ["PHB": .legacy])
        #expect(configuration.backgrounds.parents.isEmpty)
        #expect(configuration.fluff.parents.isEmpty)
    }
}
