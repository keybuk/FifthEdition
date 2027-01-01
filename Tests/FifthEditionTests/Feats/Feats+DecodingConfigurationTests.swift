//
//  Feats+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 01/01/27.
//

import Testing
@testable import FifthEdition

struct FeatsDecodingConfigurationTests {
    @Test
    func `Configuration from editions holds no parents`() {
        let configuration = Feats.DecodingConfiguration(editions: ["PHB": .legacy])
        #expect(configuration.feats.editions == ["PHB": .legacy])
        #expect(configuration.feats.parents.isEmpty)
        #expect(configuration.fluff.parents.isEmpty)
    }
}
