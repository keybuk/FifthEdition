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
    func `inferredEdition is legacy when reprinted`() {
        let rules = Condition.Rules(name: "Blinded", source: "PHB", reprintedAs: ["Blinded|XPHB"], entries: [])
        #expect(rules.inferredEdition == .legacy)
    }

    @Test
    func `inferredEdition is modern when not reprinted`() {
        let rules = Condition.Rules(name: "Blinded", source: "XPHB", entries: [])
        #expect(rules.inferredEdition == .modern)
    }

    @Test
    func `inferredEdition of the type is used through the protocol`() {
        let content: any PublishedContent = DatedContent(name: "Sage", source: "SCAG", inferredEdition: .legacy)
        #expect(content.inferredEdition == .legacy)
    }
}

/// Content that knows which edition it belongs to.
private struct DatedContent: PublishedContent {
    var name: String
    var source: String
    var page: Page?
    var srd: Reference?
    var srd52: Reference?
    var basicRules: Reference?
    var basicRules2024: Reference?
    var reprintedAs: Set<Reprint> = []
    var inferredEdition: Edition
}
