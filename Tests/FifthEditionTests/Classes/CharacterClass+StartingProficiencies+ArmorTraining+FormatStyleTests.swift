//
//  CharacterClass+StartingProficiencies+ArmorTraining+FormatStyleTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CharacterClassStartingProficienciesArmorTrainingListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedModern: [([CharacterClass.StartingProficiencies.ArmorTraining], String)] = [
        ([], ""),
        ([.category(.light)], "Light armor"),
        ([.category(.light), .category(.medium), .category(.shield)], "Light and Medium armor and Shields"),
        (
            [.category(.light), .category(.medium), .category(.heavy), .category(.shield)],
            "Light, Medium, and Heavy armor and Shields",
        ),
        ([.category(.shield)], "Shields"),
    ]

    @Test(arguments: expectedModern)
    func `armorTraining() shares the noun`(
        armor: [CharacterClass.StartingProficiencies.ArmorTraining],
        expected: String,
    ) {
        let formatted = armor.formatted(.armorTraining().locale(Self.locale))
        #expect(formatted == expected)

        let attributed = armor.formatted(.armorTraining().attributed.locale(Self.locale))
        #expect(String(attributed.characters) == formatted)
    }

    static let expectedLegacy: [([CharacterClass.StartingProficiencies.ArmorTraining], String)] = [
        ([], ""),
        ([.category(.light), .category(.medium), .category(.shield)], "Light armor, medium armor, shields"),
        ([.category(.shield)], "Shields"),
        (
            [
                .category(.light),
                .category(.medium),
                .described("{@item shield|phb|shields} (druids will not wear metal)", category: .shield),
            ],
            "Light armor, medium armor, shields (druids will not wear metal)",
        ),
    ]

    @Test(arguments: expectedLegacy)
    func `armorTraining(case:noun:) repeats the noun`(
        armor: [CharacterClass.StartingProficiencies.ArmorTraining],
        expected: String,
    ) {
        let formatted = armor.formatted(.armorTraining(case: .sentence, noun: .repeated).locale(Self.locale))
        #expect(formatted == expected)
    }
}
