//
//  ClassFeature+Identifier+ChangeableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct ClassFeatureIdentifierChangeableTests {
    static let identifier: ClassFeature.Identifier = "Rage|Barbarian|XPHB|1"

    @Test
    func `Text is changed in every part`() throws {
        let replacement = Replacement("Barbarian", replacement: "Marauder")
        #expect(try Self.identifier.applying(.replace(replacement)) == "Rage|Marauder|XPHB|1")
    }

    @Test
    func `Text is only changed in the properties that hold it`() throws {
        let replacement = Replacement("Barbarian", replacement: "Marauder")
        #expect(try Self.identifier.applying(.replace(replacement, in: [.entries])) == Self.identifier)
    }

    @Test
    func `Change that leaves an invalid identifier throws`() {
        #expect(throws: CopyError.invalidIdentifier("Rage||XPHB|1")) {
            try Self.identifier.applying(.replace(Replacement("Barbarian", replacement: "")))
        }
    }
}
