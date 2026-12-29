//
//  CharacterClass+FeatureTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct CharacterClassFeatureTests {
    @Test
    func `Feature from string literal`() {
        #expect("Rage|Barbarian||1" as CharacterClass.Feature == CharacterClass.Feature("Rage|Barbarian||1"))
    }
}
