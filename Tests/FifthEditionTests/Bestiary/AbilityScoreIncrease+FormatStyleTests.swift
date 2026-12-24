//
//  AbilityScoreIncrease+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct AbilityScoreIncreaseFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(AbilityScoreIncrease, narrow: String, wide: String)] = [
        (
            AbilityScoreIncrease([.constitution: 1]),
            "Con +1",
            "Increase your Constitution score by 1, to a maximum of 20.",
        ),
        (
            AbilityScoreIncrease([.charisma: 1], maximum: 30),
            "Cha +1",
            "Increase your Charisma score by 1, to a maximum of 30.",
        ),
        (
            AbilityScoreIncrease([.dexterity: 1, .wisdom: 2]),
            "Wis +2, Dex +1",
            """
            Increase your Dexterity score by 1, to a maximum of 20. Increase your Wisdom score by 2, \
            to a maximum of 20.
            """,
        ),
        (
            AbilityScoreIncrease(choice: .init(from: [.dexterity, .strength])),
            "Str/Dex +1",
            "Increase your Strength or Dexterity score by 1, to a maximum of 20.",
        ),
        (
            AbilityScoreIncrease(choice: .init(from: Set(Ability.allCases), amounts: [2])),
            "Any +2",
            "Increase one ability score of your choice by 2, to a maximum of 20.",
        ),
        (
            AbilityScoreIncrease(choice: .init(from: Set(Ability.allCases), amounts: [2, 1])),
            "Any +2/+1",
            "Choose an ability score to increase by 2 and another to increase by 1, to a maximum of 20.",
        ),
        (
            AbilityScoreIncrease(choice: .init(from: [.strength, .constitution, .charisma], amounts: [2, 1])),
            "Str/Con/Cha +2/+1",
            """
            From Strength, Constitution, or Charisma, choose an ability score to increase by 2 and \
            another to increase by 1, to a maximum of 20.
            """,
        ),
        (
            AbilityScoreIncrease(
                [.charisma: 2],
                choice: .init(from: Set(Ability.allCases).subtracting([.charisma]), amounts: [1, 1]),
            ),
            "Cha +2, Any Other +1/+1",
            """
            Increase your Charisma score by 2, to a maximum of 20. From Strength, Dexterity, \
            Constitution, Intelligence, or Wisdom, choose an ability score to increase by 1 and \
            another to increase by 1, to a maximum of 20.
            """,
        ),
        (
            AbilityScoreIncrease(choice: .init(
                from: Set(Ability.allCases),
                text: "Increase your {@b spellcasting} ability.",
            )),
            "Any +1",
            "Increase your spellcasting ability.",
        ),
    ]

    @Test(arguments: expectedValues)
    func `abilityScoreIncrease formats increase`(increase: AbilityScoreIncrease, narrow: String, wide: String) {
        let narrowStyle: AbilityScoreIncrease.FormatStyle = .abilityScoreIncrease(width: .narrow).locale(Self.locale)
        #expect(narrowStyle.format(increase) == narrow)

        let wideStyle: AbilityScoreIncrease.FormatStyle = .abilityScoreIncrease(width: .wide).locale(Self.locale)
        #expect(wideStyle.format(increase) == wide)

        let attributed = wideStyle.attributed.format(increase)
        #expect(String(attributed.characters) == wide)
        #expect(attributed.runs.allSatisfy { $0.abilityScoreIncrease == increase })
    }
}

struct AbilityScoreIncreaseListFormatStyleTests {
    @Test
    func `abilityScoreIncreases formats alternatives`() {
        let increases = [AbilityScoreIncrease([.strength: 2]), AbilityScoreIncrease([.dexterity: 2])]
        let formatted = increases.formatted(
            .abilityScoreIncreases(memberStyle: .abilityScoreIncrease(width: .narrow))
                .locale(Locale(identifier: "en_US")),
        )
        #expect(formatted == "Str +2 or Dex +2")
    }
}
