//
//  CharacterClass+StartingProficiencies+WeaponTraining+FormatStyleTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CharacterClassStartingProficienciesWeaponTrainingListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedModern: [([CharacterClass.StartingProficiencies.WeaponTraining], String)] = [
        ([], ""),
        ([.category(.simple)], "Simple weapons"),
        ([.category(.simple), .category(.martial)], "Simple and Martial weapons"),
        (
            [
                .category(.simple),
                .described("Martial weapons that have the {@filter Light|items|property=light} property"),
            ],
            "Simple weapons and Martial weapons that have the Light property",
        ),
    ]

    @Test(arguments: expectedModern)
    func `weaponTraining() shares the noun`(
        weapons: [CharacterClass.StartingProficiencies.WeaponTraining],
        expected: String,
    ) {
        let formatted = weapons.formatted(.weaponTraining().locale(Self.locale))
        #expect(formatted == expected)

        let attributed = weapons.formatted(.weaponTraining().attributed.locale(Self.locale))
        #expect(String(attributed.characters) == formatted)
    }

    static let expectedLegacy: [([CharacterClass.StartingProficiencies.WeaponTraining], String)] = [
        ([.category(.simple), .category(.martial)], "Simple weapons, martial weapons"),
        (
            [
                .category(.simple),
                .described("{@item longsword|phb|longswords}"),
                .described("{@item rapier|phb|rapiers}"),
            ],
            "Simple weapons, longswords, rapiers",
        ),
        ([.described("{@item dagger|phb|daggers}"), .described("{@item dart|phb|darts}")], "Daggers, darts"),
        ([.category(.simple), .optional("firearms")], "Simple weapons, firearms (optional)"),
    ]

    @Test(arguments: expectedLegacy)
    func `weaponTraining(case:noun:) repeats the noun`(
        weapons: [CharacterClass.StartingProficiencies.WeaponTraining],
        expected: String,
    ) {
        let formatted = weapons.formatted(.weaponTraining(case: .sentence, noun: .repeated).locale(Self.locale))
        #expect(formatted == expected)
    }
}
