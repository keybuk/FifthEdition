//
//  PublishedContentTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Testing
@testable import FifthEdition

struct PublishedContentTests {
    @Test
    func `edition is legacy when reprinted`() {
        let rules = Condition.Rules(name: "Blinded", source: "PHB", reprintedAs: ["Blinded|XPHB"], entries: [])
        #expect(rules.edition == .legacy)
    }

    @Test
    func `edition is modern when not reprinted`() {
        let rules = Condition.Rules(name: "Blinded", source: "XPHB", entries: [])
        #expect(rules.edition == .modern)
    }

    @Test
    func `edition of the type is used through the protocol`() {
        let content: any PublishedContent = DatedContent(name: "Sage", source: "SCAG", edition: .legacy)
        #expect(content.edition == .legacy)
    }

    @Test
    func `entity of the type is used through the protocol`() {
        let content: any PublishedContent = Condition.Rules(name: "Blinded", source: "XPHB", entries: [])
        #expect(type(of: content).entity == .condition)
    }
}

/// Content that knows which edition it belongs to.
private struct DatedContent: PublishedContent {
    static let entity: Entity = .background

    var name: String
    var source: String
    var page: Page?
    var srd: Reference?
    var srd52: Reference?
    var basicRules: Reference?
    var basicRules2024: Reference?
    var reprintedAs: Set<Reprint> = []
    var edition: Edition
}
