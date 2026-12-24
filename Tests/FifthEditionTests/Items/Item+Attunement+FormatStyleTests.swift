//
//  Item+Attunement+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemAttunementFormatStyleTests {
    @Test
    func `Attunement`() {
        let formatted = Item.Attunement(requirement: .anyone).formatted()
        #expect(formatted == "Requires Attunement")
    }

    @Test
    func `Attunement in lowercase`() {
        let formatted = Item.Attunement(requirement: .anyone).formatted(.itemAttunement(case: .lowercased))
        #expect(formatted == "requires attunement")
    }

    @Test
    func `Optional attunement`() {
        let formatted = Item.Attunement(requirement: .optional).formatted()
        #expect(formatted == "Attunement Optional")
    }

    @Test
    func `Restricted attunement`() {
        let formatted = Item.Attunement(requirement: .restricted("by a {@class wizard}")).formatted()
        #expect(formatted == "Requires Attunement by a Wizard")
    }
}
