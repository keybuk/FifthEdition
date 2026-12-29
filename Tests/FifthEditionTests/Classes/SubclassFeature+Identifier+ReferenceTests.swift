//
//  SubclassFeature+Identifier+ReferenceTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubclassFeatureIdentifierReferenceTests {
    @Test
    func `init from reference is identifier that has it`() {
        let identifier: SubclassFeature.Identifier = "Blessed Strikes|Cleric||Knowledge||8|TCE"
        #expect(SubclassFeature.Identifier(reference: identifier.reference) == identifier)
    }

    @Test(arguments: [
        ("{@subclassFeature Frenzy|Barbarian||Berserker||3}", "Frenzy|Barbarian||Berserker||3"),
        ("{@subclassFeature Frenzy|Barbarian|XPHB|Berserker|XPHB|3}", "Frenzy|Barbarian|XPHB|Berserker|XPHB|3"),
    ] as [(String, SubclassFeature.Identifier)])
    func `init from reference in markup`(markup: String, identifier: SubclassFeature.Identifier) throws {
        let reference = try #require(AttributedString(markup: markup).reference)
        #expect(SubclassFeature.Identifier(reference: reference) == identifier)
    }

    @Test
    func `init from reference to something else is nil`() {
        #expect(SubclassFeature.Identifier(reference: .content(.feat, name: "Frenzy", source: nil)) == nil)
    }
}
