//
//  MagicVariant+Requirement+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct MagicVariantRequirementCodableTests {
    @Test
    func `Requirement with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Dart",
                "source": "XPHB",
                "type": "R|XPHB",
                "weaponCategory": "simple",
                "property": "T|XPHB",
                "dmgType": "P",
                "scfType": "arcane",
                "weapon": true,
                "customProperties": {
                    "Forged": true
                }
            }
            """,
            value: MagicVariant.Requirement(
                names: ["Dart"],
                source: "XPHB",
                type: Sourced(.rangedWeapon, source: "XPHB"),
                weaponCategory: .simple,
                properties: [Sourced(.thrown, source: "XPHB")],
                damageType: .piercing,
                focusType: .arcane,
                kinds: [.weapon],
                customProperties: ["Forged": true],
            ),
        )
    }

    @Test
    func `Requirement with a choice`() throws {
        try testCodable(
            json: """
            {
                "name": [
                    "Dart",
                    "Sling"
                ],
                "property": [
                    "F",
                    "T"
                ]
            }
            """,
            value: MagicVariant.Requirement(
                names: ["Dart", "Sling"],
                properties: [Sourced(.finesse), Sourced(.thrown)],
            ),
        )
    }

    @Test(arguments: [#"{"shiny": true}"#, #"{"sword": false}"#])
    func `Unknown requirement`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(MagicVariant.Requirement.self, from: Data(json.utf8))
        }
    }
}
