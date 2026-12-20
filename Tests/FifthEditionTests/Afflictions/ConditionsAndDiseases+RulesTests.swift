//
//  ConditionsAndDiseases+RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

import Testing
@testable import FifthEdition

struct ConditionsAndDiseasesRulesTests {
    static let blinded = Condition.Rules(name: "Blinded", source: "PHB", reprintedAs: ["Blinded|XPHB"], entries: [])
    static let modernBlinded = Condition.Rules(name: "Blinded", source: "XPHB", entries: [])
    static let cackleFever = Disease.Rules(name: "Cackle Fever",
                                           source: "DMG",
                                           reprintedAs: ["Cackle Fever|XDMG"],
                                           entries: [])
    static let modernCackleFever = Disease.Rules(name: "Cackle Fever", source: "XDMG", entries: [])
    static let blueMistFever = Disease.Rules(name: "Blue Mist Fever", source: "ToA", entries: [])
    static let surprised = Status.Rules(name: "Surprised", source: "PHB", reprintedAs: ["Surprised|XPHB"], entries: [])
    static let modernSurprised = Status.Rules(name: "Surprised", source: "XPHB", entries: [])
    static let bloodied = Status.Rules(name: "Bloodied", source: "XPHB", entries: [])

    static let conditionsAndDiseases = ConditionsAndDiseases(
        condition: [blinded, modernBlinded],
        disease: [blueMistFever, cackleFever, modernCackleFever],
        status: [bloodied, surprised, modernSurprised],
    )

    @Test
    func `Condition rules for the legacy edition`() {
        #expect(Self.conditionsAndDiseases.rules(for: .blinded, edition: .legacy) == Self.blinded)
    }

    @Test
    func `Condition rules for the modern edition`() {
        #expect(Self.conditionsAndDiseases.rules(for: .blinded, edition: .modern) == Self.modernBlinded)
    }

    @Test
    func `Condition without rules`() {
        #expect(Self.conditionsAndDiseases.rules(for: .charmed, edition: .modern) == nil)
    }

    @Test
    func `Disease rules for the legacy edition`() {
        #expect(Self.conditionsAndDiseases.rules(for: Disease("Cackle Fever"), edition: .legacy) == Self.cackleFever)
    }

    @Test
    func `Disease rules for the modern edition`() {
        #expect(Self.conditionsAndDiseases.rules(for: Disease("Cackle Fever"), edition: .modern)
            == Self.modernCackleFever)
    }

    @Test(arguments: Edition.allCases)
    func `Disease rules published once`(edition: Edition) {
        #expect(Self.conditionsAndDiseases.rules(for: Disease("Blue Mist Fever"), edition: edition)
            == Self.blueMistFever)
    }

    @Test
    func `Disease without rules`() {
        #expect(Self.conditionsAndDiseases.rules(for: Disease("Sewer Plague"), edition: .modern) == nil)
    }

    @Test
    func `Status rules for the legacy edition`() {
        #expect(Self.conditionsAndDiseases.rules(for: .surprised, edition: .legacy) == Self.surprised)
    }

    @Test
    func `Status rules for the modern edition`() {
        #expect(Self.conditionsAndDiseases.rules(for: .surprised, edition: .modern) == Self.modernSurprised)
    }

    @Test(arguments: Edition.allCases)
    func `Status rules published once`(edition: Edition) {
        #expect(Self.conditionsAndDiseases.rules(for: .bloodied, edition: edition) == Self.bloodied)
    }
}
