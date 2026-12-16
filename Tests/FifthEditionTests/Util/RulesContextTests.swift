//
//  RulesContextTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/15/26.
//

import Testing
@testable import FifthEdition

/// Tests that set the shared context run one at a time, and no other suite may set it.
@MainActor
@Suite(.serialized)
struct RulesContextTests {
    static let blinded = Condition.Rules(name: "Blinded", source: "PHB", reprintedAs: ["Blinded|XPHB"], entries: [])
    static let modernBlinded = Condition.Rules(name: "Blinded", source: "XPHB", entries: [])
    static let cackleFever = Disease.Rules(name: "Cackle Fever", source: "DMG", entries: [])
    static let bloodied = Status.Rules(name: "Bloodied", source: "XPHB", entries: [])

    static let conditionsAndDiseases = ConditionsAndDiseases(
        condition: [blinded, modernBlinded],
        disease: [cackleFever],
        status: [bloodied],
    )

    @Test
    func `rules is nil without a shared context`() {
        RulesContext.shared = nil
        #expect(Condition.blinded.rules == nil)
        #expect(Condition.blinded.rules(edition: .modern) == nil)
    }

    @Test
    func `rules uses the edition of the shared context`() {
        RulesContext.shared = RulesContext(store: Self.conditionsAndDiseases, edition: .legacy)
        defer { RulesContext.shared = nil }

        #expect(Condition.blinded.rules == Self.blinded)
    }

    @Test
    func `rules(edition:) uses the given edition`() {
        RulesContext.shared = RulesContext(store: Self.conditionsAndDiseases, edition: .legacy)
        defer { RulesContext.shared = nil }

        #expect(Condition.blinded.rules(edition: .modern) == Self.modernBlinded)
    }

    @Test
    func `rules is nil when the store has none`() {
        RulesContext.shared = RulesContext(store: Self.conditionsAndDiseases, edition: .modern)
        defer { RulesContext.shared = nil }

        #expect(Condition.charmed.rules == nil)
    }

    @Test
    func `Disease rules`() {
        RulesContext.shared = RulesContext(store: Self.conditionsAndDiseases, edition: .modern)
        defer { RulesContext.shared = nil }

        #expect(Disease("Cackle Fever").rules == Self.cackleFever)
    }

    @Test
    func `Status rules`() {
        RulesContext.shared = RulesContext(store: Self.conditionsAndDiseases, edition: .modern)
        defer { RulesContext.shared = nil }

        #expect(Status.bloodied.rules == Self.bloodied)
    }
}
