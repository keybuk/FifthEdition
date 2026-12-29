//
//  SkillProficienciesFormatStyleTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SkillProficienciesFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let cleric: [Proficiencies<Skill>] = [
        .init(choices: [
            .init(from: [.value(.religion), .value(.history), .value(.insight)], count: 2),
        ]),
    ]

    static let expectedListed: [([Proficiencies<Skill>], String)] = [
        ([], ""),
        (cleric, "Choose 2: History, Insight, or Religion"),
        ([.init(choices: [.init(from: [.group(.any)], count: 3)])], "Choose any 3 skills"),
        ([.init(choices: [.init(from: [.group(.any)])])], "Choose any 1 skill"),
        ([.init(choices: [.init(from: Set(Skill.allCases.map { .value($0) }))])], "Choose any 1 skill"),
        ([.init([.stealth, .deception])], "Deception and Stealth"),
        (
            [.init([.stealth], choices: [.init(from: [.value(.arcana), .value(.history)])])],
            "Stealth; Choose 1: Arcana or History",
        ),
        ([.init([.stealth]), .init([.arcana])], "Stealth or Arcana"),
    ]

    @Test(arguments: expectedListed)
    func `skillProficiencies() lists skills`(proficiencies: [Proficiencies<Skill>], expected: String) {
        let formatted = proficiencies.formatted(.skillProficiencies().locale(Self.locale))
        #expect(formatted == expected)

        let attributed = proficiencies.formatted(.skillProficiencies().attributed.locale(Self.locale))
        #expect(String(attributed.characters) == formatted)
    }

    @Test
    func `skillProficiencies() emphasizes only the number to choose`() {
        let attributed = Self.cleric.formatted(.skillProficiencies().attributed.locale(Self.locale))
        let emphasized = attributed.runs
            .filter { $0.inlinePresentationIntent == .emphasized }
            .map { String(attributed[$0.range].characters) }
            .joined()
        #expect(emphasized == "Choose 2:")
        #expect(attributed.runs.compactMap(\.skill) == [.history, .insight, .religion])
    }

    static let expectedSentences: [([Proficiencies<Skill>], String)] = [
        ([], ""),
        (cleric, "Choose two from History, Insight, and Religion"),
        ([.init(choices: [.init(from: [.group(.any)], count: 3)])], "Choose any three"),
        ([.init(choices: [.init(from: Set(Skill.allCases.map { .value($0) }))])], "Choose any one"),
        (
            [.init([.stealth], choices: [.init(from: [.value(.arcana), .value(.history)])])],
            "Stealth; Choose one from Arcana and History",
        ),
    ]

    @Test(arguments: expectedSentences)
    func `skillProficiencies(choice:) writes sentences`(proficiencies: [Proficiencies<Skill>], expected: String) {
        let formatted = proficiencies.formatted(.skillProficiencies(choice: .sentence).locale(Self.locale))
        #expect(formatted == expected)
    }

    @Test
    func `skillProficiencies(skillStyle:) formats skills with style`() {
        let formatted = Self.cleric.formatted(
            .skillProficiencies(choice: .sentence, skillStyle: .skill(case: .lowercased)).locale(Self.locale),
        )
        #expect(formatted == "Choose two from history, insight, and religion")
    }
}
