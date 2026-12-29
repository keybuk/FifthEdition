//
//  ClassFeature+Identifier+ReferenceTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ClassFeatureIdentifierReferenceTests {
    static let identifier: ClassFeature.Identifier = "Primal Knowledge|Barbarian||3|TCE"

    @Test
    func `init from reference is identifier that has it`() {
        #expect(ClassFeature.Identifier(reference: Self.identifier.reference) == Self.identifier)
    }

    @Test(arguments: [
        ("{@classFeature Rage|Barbarian||1}", "Rage|Barbarian||1"),
        ("{@classFeature Rage|Barbarian|XPHB|1}", "Rage|Barbarian|XPHB|1"),
        ("{@classFeature Primal Knowledge|Barbarian||3|TCE|knowledge}", "Primal Knowledge|Barbarian||3|TCE"),
    ] as [(String, ClassFeature.Identifier)])
    func `init from reference in markup`(markup: String, identifier: ClassFeature.Identifier) throws {
        let reference = try #require(AttributedString(markup: markup).reference)
        #expect(ClassFeature.Identifier(reference: reference) == identifier)
    }

    @Test(arguments: [
        .classFeature(name: "Rage", className: nil, classSource: nil, level: 1, source: nil),
        .classFeature(name: "Rage", className: "Barbarian", classSource: nil, level: nil, source: nil),
        .content(.feat, name: "Rage", source: nil),
    ] as [MarkupReference])
    func `init from reference to something else is nil`(reference: MarkupReference) {
        #expect(ClassFeature.Identifier(reference: reference) == nil)
    }

    @Test
    func `tag has reference and text`() throws {
        let attributed = try AttributedString(markup: Self.identifier.tag())
        #expect(String(attributed.characters) == "Primal Knowledge")
        #expect(attributed.reference == Self.identifier.reference)

        let named = try AttributedString(markup: Self.identifier.tag(text: "Knowledge"))
        #expect(String(named.characters) == "Knowledge")
        #expect(named.reference == Self.identifier.reference)
    }
}
