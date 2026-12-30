//
//  CharacterClass+Feature+ChangeableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct CharacterClassFeatureChangeableTests {
    static let feature = CharacterClass.Feature(
        "Barbarian Subclass|Barbarian|XPHB|3",
        subclassGain: .placeholder,
        tableDisplayName: "Primal Path",
    )

    @Test
    func `Text is changed in the identifier`() throws {
        let replacement = Replacement("Barbarian", replacement: "Marauder", isTagInsensitive: true)
        var expected = Self.feature
        expected.identifier = "Marauder Subclass|Marauder|XPHB|3"
        #expect(try Self.feature.applying(.replace(replacement)) == expected)
    }

    @Test
    func `Name is that of the identifier`() {
        var feature = Self.feature
        #expect(feature.name == "Barbarian Subclass")

        feature.name = "Primal Path"
        #expect(feature.identifier == "Primal Path|Barbarian|XPHB|3")
    }
}
