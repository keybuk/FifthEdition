//
//  Objects+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Testing
@testable import FifthEdition

struct ObjectsDecodingConfigurationTests {
    @Test
    func `Configuration from editions holds no parents`() {
        let configuration = Objects.DecodingConfiguration(editions: ["PHB": .legacy])
        #expect(configuration.objects.editions == ["PHB": .legacy])
        #expect(configuration.objects.parents.isEmpty)
        #expect(configuration.fluff.parents.isEmpty)
    }
}
