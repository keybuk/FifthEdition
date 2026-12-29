//
//  Subclass+Identifier+ReferenceTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubclassIdentifierReferenceTests {
    @Test
    func `init from reference is identifier that has it`() {
        let identifier: Subclass.Identifier = "Zealot|Barbarian||XGE"
        #expect(Subclass.Identifier(reference: identifier.reference) == identifier)
    }

    @Test(arguments: [
        ("{@subclass Berserker|Barbarian}", "Berserker|Barbarian"),
        ("{@subclass Berserker|Barbarian|XPHB|XPHB}", "Berserker|Barbarian|XPHB|XPHB"),
        ("{@class Barbarian|XPHB|Berserker|Berserker|XPHB}", "Berserker|Barbarian|XPHB|XPHB"),
    ] as [(String, Subclass.Identifier)])
    func `init from reference in markup`(markup: String, identifier: Subclass.Identifier) throws {
        let reference = try #require(AttributedString(markup: markup).reference)
        #expect(Subclass.Identifier(reference: reference) == identifier)
    }

    @Test(arguments: [
        .characterClass(name: "Barbarian", source: nil, subclassName: nil, subclassSource: nil, feature: nil),
        .subclass(name: "Berserker", className: nil, classSource: nil, source: nil),
        .content(.feat, name: "Berserker", source: nil),
    ] as [MarkupReference])
    func `init from reference to something else is nil`(reference: MarkupReference) {
        #expect(Subclass.Identifier(reference: reference) == nil)
    }
}
