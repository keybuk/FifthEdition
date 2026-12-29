//
//  CharacterClass+Feature+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct CharacterClassFeatureCodableTests {
    @Test
    func `Feature`() throws {
        try testCodable(
            json: """
            "Rage|Barbarian|XPHB|1"
            """,
            value: CharacterClass.Feature("Rage|Barbarian|XPHB|1"),
        )
    }

    @Test
    func `Feature that stands for those of the subclass`() throws {
        try testCodable(
            json: """
            {
                "classFeature": "Barbarian Subclass|Barbarian|XPHB|3",
                "gainSubclassFeature": true
            }
            """,
            value: CharacterClass.Feature("Barbarian Subclass|Barbarian|XPHB|3", subclassGain: .placeholder),
        )
    }

    @Test
    func `Feature with content that gives those of the subclass`() throws {
        try testCodable(
            json: """
            {
                "classFeature": "Sacred Oath|Paladin||3",
                "gainSubclassFeature": true,
                "gainSubclassFeatureHasContent": true
            }
            """,
            value: CharacterClass.Feature("Sacred Oath|Paladin||3", subclassGain: .additional),
        )
    }

    @Test
    func `Feature with another name in the table`() throws {
        try testCodable(
            json: """
            {
                "classFeature": "Channel Divinity|Cleric||2",
                "tableDisplayName": "Channel Divinity (1/rest)"
            }
            """,
            value: CharacterClass.Feature(
                "Channel Divinity|Cleric||2",
                tableDisplayName: "Channel Divinity (1/rest)",
            ),
        )
    }
}
