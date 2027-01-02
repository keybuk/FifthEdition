//
//  Rewards+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 01/02/27.
//

import Testing
@testable import FifthEdition

struct RewardsDecodingConfigurationTests {
    @Test
    func `Configuration from editions holds no parents`() {
        let configuration = Rewards.DecodingConfiguration(editions: ["PHB": .legacy])
        #expect(configuration.rewards.editions == ["PHB": .legacy])
        #expect(configuration.rewards.parents.isEmpty)
        #expect(configuration.fluff.parents.isEmpty)
    }
}
