//
//  OptionalFeatureTypeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct OptionalFeatureTypeComparableTests {
    @Test
    func `Types are sorted by name`() {
        let types: Set<OptionalFeatureType> = [.pactBoon, .metamagic, .eldritchInvocation]
        #expect(types.sorted() == [.eldritchInvocation, .metamagic, .pactBoon])
    }
}
