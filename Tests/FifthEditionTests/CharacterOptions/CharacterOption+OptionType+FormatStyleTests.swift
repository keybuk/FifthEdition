//
//  CharacterOption+OptionType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CharacterOptionOptionTypeFormatStyleTests {
    @Test
    func `characterOptionType formats type`() {
        let type = CharacterOption.OptionType.supernaturalGift
        #expect(type.formatted(.characterOptionType) == "Supernatural Gift")

        let attributed = type.formatted(.characterOptionType.attributed)
        #expect(String(attributed.characters) == "Supernatural Gift")
        #expect(attributed.characterOptionType == type)
    }
}

struct CharacterOptionOptionTypeListFormatStyleTests {
    @Test
    func `characterOptionTypes() formats types`() {
        let types: Set<CharacterOption.OptionType> = [.supernaturalGift, .darkGift]
        #expect(types.formatted(.characterOptionTypes()) == "Dark Gift/Supernatural Gift")
        #expect(String(types.formatted(.characterOptionTypes().attributed).characters)
            == "Dark Gift/Supernatural Gift")
    }
}
