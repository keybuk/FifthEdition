//
//  SubclassFeature+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SubclassFeatureCodableTests {
    @Test
    func `Subclass feature with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Frenzy",
                "source": "XPHB",
                "className": "Barbarian",
                "classSource": "XPHB",
                "subclassShortName": "Berserker",
                "subclassSource": "XPHB",
                "level": 3,
                "entries": [
                    "You deal extra damage while your Rage is active."
                ]
            }
            """,
            value: SubclassFeature(
                name: "Frenzy",
                source: "XPHB",
                subclass: "Berserker|Barbarian|XPHB|XPHB",
                level: 3,
                entries: ["You deal extra damage while your Rage is active."],
            ),
        )
    }

    @Test
    func `Subclass feature with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Blessed Strikes",
                "source": "TCE",
                "className": "Cleric",
                "classSource": "PHB",
                "subclassShortName": "Knowledge",
                "subclassSource": "PHB",
                "level": 8,
                "header": 2,
                "page": 31,
                "type": "inset",
                "entries": [
                    "You are blessed with divine might in battle."
                ],
                "isClassFeatureVariant": true,
                "isGainAtNextFeatureLevel": true,
                "otherSources": [
                    {
                        "source": "PHB",
                        "page": 59
                    }
                ],
                "referenceSources": [
                    "DMG"
                ],
                "consumes": {
                    "name": "Channel Divinity"
                },
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "reprintedAs": [
                    "Blessed Strikes|XPHB"
                ]
            }
            """,
            value: SubclassFeature(
                name: "Blessed Strikes",
                source: "TCE",
                page: 31,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                otherSources: [Citation("PHB", page: 59)],
                referenceSources: ["DMG"],
                reprintedAs: ["Blessed Strikes|XPHB"],
                subclass: "Knowledge|Cleric",
                level: 8,
                cost: ResourceCost("Channel Divinity"),
                isClassFeatureVariant: true,
                isGainedAtNextFeatureLevel: true,
                entries: ["You are blessed with divine might in battle."],
                form: .inset,
                headingDepth: 2,
            ),
        )
    }

    @Test
    func `Unknown form throws`() {
        let json = """
        {
            "name": "Frenzy",
            "source": "XPHB",
            "className": "Barbarian",
            "classSource": "XPHB",
            "subclassShortName": "Berserker",
            "subclassSource": "XPHB",
            "level": 3,
            "type": "limerick",
            "entries": []
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SubclassFeature.self, from: Data(json.utf8))
        }
    }
}
