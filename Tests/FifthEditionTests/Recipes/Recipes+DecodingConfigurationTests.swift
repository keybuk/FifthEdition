//
//  Recipes+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 01/02/27.
//

import Testing
@testable import FifthEdition

struct RecipesDecodingConfigurationTests {
    @Test
    func `Configuration from editions holds no parents`() {
        let configuration = Recipes.DecodingConfiguration(editions: ["PHB": .legacy])
        #expect(configuration.recipes.editions == ["PHB": .legacy])
        #expect(configuration.recipes.parents.isEmpty)
        #expect(configuration.fluff.parents.isEmpty)
    }
}
