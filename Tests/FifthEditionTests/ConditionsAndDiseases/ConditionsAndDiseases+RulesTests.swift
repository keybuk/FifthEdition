//
//  ConditionsAndDiseases+RulesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

import Testing
@testable import FifthEdition

struct ConditionsAndDiseasesRulesTests {
    static let blinded = Condition.Rules(name: "Blinded", entries: [], source: "PHB", reprintedAs: ["Blinded|XPHB"])
    static let modernBlinded = Condition.Rules(name: "Blinded", entries: [], source: "XPHB")
    static let cackleFever = Disease.Rules(name: "Cackle Fever",
                                           entries: [],
                                           source: "DMG",
                                           reprintedAs: ["Cackle Fever|XDMG"])
    static let modernCackleFever = Disease.Rules(name: "Cackle Fever", entries: [], source: "XDMG")
    static let blueMistFever = Disease.Rules(name: "Blue Mist Fever", entries: [], source: "ToA")
    static let surprised = Status.Rules(name: "Surprised", entries: [], source: "PHB", reprintedAs: ["Surprised|XPHB"])
    static let modernSurprised = Status.Rules(name: "Surprised", entries: [], source: "XPHB")
    static let bloodied = Status.Rules(name: "Bloodied", entries: [], source: "XPHB")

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
