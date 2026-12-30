//
//  SubclassFeature+Identifier+ChangeableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct SubclassFeatureIdentifierChangeableTests {
    static let identifier: SubclassFeature.Identifier = "Frenzy|Barbarian|XPHB|Berserker|XPHB|3"

    @Test
    func `Text is changed in every part`() throws {
        let replacement = Replacement("Barbarian", replacement: "Marauder")
        #expect(try Self.identifier.applying(.replace(replacement)) == "Frenzy|Marauder|XPHB|Berserker|XPHB|3")
    }

    @Test
    func `Text is only changed in the properties that hold it`() throws {
        let replacement = Replacement("Barbarian", replacement: "Marauder")
        #expect(try Self.identifier.applying(.replace(replacement, in: [.entries])) == Self.identifier)
    }

    @Test
    func `Change that leaves an invalid identifier throws`() {
        #expect(throws: CopyError.invalidIdentifier("Frenzy||XPHB|Berserker|XPHB|3")) {
            try Self.identifier.applying(.replace(Replacement("Barbarian", replacement: "")))
        }
    }
}
