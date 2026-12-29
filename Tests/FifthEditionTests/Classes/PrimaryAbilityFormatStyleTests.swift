//
//  PrimaryAbilityFormatStyleTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct PrimaryAbilityFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [([Set<Ability>], String)] = [
        ([], ""),
        ([[.intelligence]], "Intelligence"),
        ([[.strength], [.dexterity]], "Strength or Dexterity"),
        ([[.wisdom, .dexterity]], "Dexterity and Wisdom"),
        ([[.strength], [.wisdom, .dexterity]], "Strength or Dexterity and Wisdom"),
    ]

    @Test(arguments: expectedValues)
    func `primaryAbility formats abilities`(primaryAbility: [Set<Ability>], expected: String) {
        let formatted = primaryAbility.formatted(.primaryAbility.locale(Self.locale))
        #expect(formatted == expected)

        let attributed = primaryAbility.formatted(.primaryAbility.attributed.locale(Self.locale))
        #expect(String(attributed.characters) == formatted)
    }

    @Test
    func `primaryAbility sets ability attribute`() {
        let primaryAbility: [Set<Ability>] = [[.strength], [.dexterity]]
        let attributed = primaryAbility.formatted(.primaryAbility.attributed.locale(Self.locale))
        #expect(attributed.runs.compactMap(\.ability) == [.strength, .dexterity])
    }
}
