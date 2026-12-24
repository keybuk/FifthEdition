//
//  Rarity+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct RarityFormatStyleTests {
    @Test
    func `Rarity with capitals`() {
        let formatted = Rarity.veryRare.formatted()
        #expect(formatted == "Very Rare")
    }

    @Test
    func `Rarity in lowercase`() {
        let formatted = Rarity.veryRare.formatted(.rarity(case: .lowercased))
        #expect(formatted == "very rare")
    }

    @Test
    func `Rarity that varies`() {
        let formatted = Rarity.varies.formatted()
        #expect(formatted == "Rarity Varies")
    }

    @Test
    func `Rarity that varies, in lowercase`() {
        let formatted = Rarity.varies.formatted(.rarity(case: .lowercased))
        #expect(formatted == "rarity varies")
    }
}
