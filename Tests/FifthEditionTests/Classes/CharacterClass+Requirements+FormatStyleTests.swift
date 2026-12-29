//
//  CharacterClass+Requirements+FormatStyleTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CharacterClassRequirementsFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(CharacterClass.Requirements, String)] = [
        (.init(), ""),
        (.init(abilities: [.intelligence: 13]), "Intelligence 13"),
        (.init(abilities: [.wisdom: 13, .dexterity: 13]), "Dexterity 13 and Wisdom 13"),
        (.init(alternatives: [[.dexterity: 13, .strength: 13]]), "Strength 13 or Dexterity 13"),
        (
            .init(abilities: [.charisma: 13], alternatives: [[.dexterity: 13, .strength: 13]]),
            "Strength 13 or Dexterity 13; Charisma 13",
        ),
        (.init(abilities: [.charisma: 1000]), "Charisma 1,000"),
    ]

    @Test(arguments: expectedValues)
    func `classRequirements formats ability scores`(requirements: CharacterClass.Requirements, expected: String) {
        let formatted = requirements.formatted(.classRequirements.locale(Self.locale))
        #expect(formatted == expected)

        let attributed = requirements.formatted(.classRequirements.attributed.locale(Self.locale))
        #expect(String(attributed.characters) == formatted)
    }

    @Test
    func `classRequirements sets ability attribute`() {
        let requirements = CharacterClass.Requirements(abilities: [.wisdom: 13, .dexterity: 13])
        let attributed = requirements.formatted(.classRequirements.attributed.locale(Self.locale))
        #expect(attributed.runs.compactMap(\.ability) == [.dexterity, .wisdom])
    }
}
