//
//  CharacterClass+StartingProficiencies+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CharacterClassStartingProficienciesCodableTests {
    @Test
    func `Proficiencies with all properties`() throws {
        try testCodable(
            json: """
            {
                "armor": [
                    "light",
                    {
                        "proficiency": "shield",
                        "full": "shields (druids will not wear armor or use shields made of metal)"
                    }
                ],
                "armorProficiencies": [
                    {
                        "light": true,
                        "shield": true
                    }
                ],
                "weapons": [
                    "simple",
                    "{@item longsword|phb|longswords}",
                    {
                        "proficiency": "firearms",
                        "optional": true
                    }
                ],
                "weaponProficiencies": [
                    {
                        "simple": true
                    }
                ],
                "tools": [
                    "{@item Herbalism kit|PHB}"
                ],
                "toolProficiencies": [
                    {
                        "herbalism kit": true
                    }
                ],
                "skills": [
                    {
                        "choose": {
                            "from": [
                                "arcana",
                                "nature"
                            ],
                            "count": 2
                        }
                    }
                ]
            }
            """,
            value: CharacterClass.StartingProficiencies(
                armor: [
                    .category(.light),
                    .described(
                        "shields (druids will not wear armor or use shields made of metal)",
                        category: .shield,
                    ),
                ],
                armorProficiencies: [.init([.category(.light), .category(.shield)])],
                weapons: [
                    .category(.simple),
                    .described("{@item longsword|phb|longswords}"),
                    .optional("firearms"),
                ],
                weaponProficiencies: [.init([.category(.simple)])],
                tools: ["{@item Herbalism kit|PHB}"],
                toolProficiencies: [.init([.herbalismKit])],
                skills: [.init(choices: [.init(from: [.value(.arcana), .value(.nature)], count: 2)])],
            ),
        )
    }

    @Test
    func `Any skills`() throws {
        try testCodable(
            json: """
            {
                "skills": [
                    {
                        "any": 3
                    }
                ]
            }
            """,
            value: CharacterClass.StartingProficiencies(
                skills: [.init(choices: [.init(from: [.group(.any)], count: 3)])],
            ),
        )
    }

    @Test
    func `Weapon that isn't optional`() throws {
        try testCodable(
            json: """
            {
                "proficiency": "martial",
                "optional": false
            }
            """,
            value: CharacterClass.StartingProficiencies.WeaponTraining.category(.martial),
            encodedJson: """
            "martial"
            """,
        )
    }

    @Test
    func `Unknown armor throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                CharacterClass.StartingProficiencies.self,
                from: Data(#"{"armor": ["bathrobe"]}"#.utf8),
            )
        }
    }
}
