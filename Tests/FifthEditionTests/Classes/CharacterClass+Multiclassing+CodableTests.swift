//
//  CharacterClass+Multiclassing+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct CharacterClassMulticlassingCodableTests {
    @Test
    func `Multiclassing with all properties`() throws {
        try testCodable(
            json: """
            {
                "requirements": {
                    "dex": 13,
                    "wis": 13
                },
                "proficienciesGained": {
                    "weapons": [
                        "simple"
                    ]
                },
                "entries": [
                    "You must find a master to teach you."
                ],
                "requirementsSpecial": "{@disease Curse of Lycanthropy}"
            }
            """,
            value: CharacterClass.Multiclassing(
                requirements: .init(abilities: [.dexterity: 13, .wisdom: 13]),
                otherRequirements: "{@disease Curse of Lycanthropy}",
                proficienciesGained: .init(weapons: [.category(.simple)]),
                entries: ["You must find a master to teach you."],
            ),
        )
    }

    @Test
    func `Multiclassing with nothing but the usual rules`() throws {
        try testCodable(json: "{}", value: CharacterClass.Multiclassing())
    }
}
