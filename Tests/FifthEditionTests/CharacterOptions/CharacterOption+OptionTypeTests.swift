//
//  CharacterOption+OptionTypeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct CharacterOptionOptionTypeComparableTests {
    @Test
    func `Types are sorted by name`() {
        let types: Set<CharacterOption.OptionType> = [.supernaturalGift, .characterSecret, .replacementFeature]
        #expect(types.sorted() == [.characterSecret, .replacementFeature, .supernaturalGift])
    }
}
