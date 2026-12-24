//
//  Trap+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct TrapCodableTests {
    @Test
    func `Trap with minimal properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Net",
                "source": "DMG",
                "trapHazType": "MECH",
                "entries": [
                    "A net falls."
                ]
            }
            """,
            value: Trap(name: "Net", source: "DMG", type: .mechanical, entries: ["A net falls."]),
        )
    }

    @Test
    func `Trap with all properties`() throws {
        try testCodable(
            json: """
            {
                "name": "Poisoned Tempest",
                "alias": [
                    "Gas"
                ],
                "trapHazType": "CMPX",
                "source": "XGE",
                "page": 119,
                "otherSources": [
                    {
                        "source": "HB"
                    }
                ],
                "referenceSources": [
                    "DMG"
                ],
                "reprintedAs": [
                    "Tempest|HB"
                ],
                "entries": [
                    "It is poisonous."
                ],
                "rating": [
                    {
                        "tier": 3,
                        "threat": "deadly"
                    }
                ],
                "trigger": [
                    "Someone lifts the lid."
                ],
                "duration": [
                    {
                        "type": "instant"
                    }
                ],
                "initiative": 3,
                "initiativeNote": "but see below",
                "effect": [
                    "Gas."
                ],
                "eActive": [
                    "More gas."
                ],
                "eDynamic": [
                    "Even more gas."
                ],
                "eConstant": [
                    "It smells."
                ],
                "countermeasures": [
                    "Close the lid."
                ],
                "hauntBonus": "+4",
                "legacy": true,
                "hasFluff": true,
                "hasFluffImages": true,
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true
            }
            """,
            value: Trap(
                name: "Poisoned Tempest",
                alias: ["Gas"],
                source: "XGE",
                page: 119,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                isLegacy: true,
                otherSources: [Citation("HB")],
                referenceSources: ["DMG"],
                reprintedAs: ["Tempest|HB"],
                type: .complex,
                ratings: [.init(.deadly, levels: 11...16)],
                duration: [.init(.instant)],
                hauntBonus: 4,
                initiative: .init(.twentyAndTen, note: "but see below"),
                entries: ["It is poisonous."],
                trigger: ["Someone lifts the lid."],
                effect: ["Gas."],
                activeElements: ["More gas."],
                dynamicElements: ["Even more gas."],
                constantElements: ["It smells."],
                countermeasures: ["Close the lid."],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }

    @Test
    func `Unknown initiative throws`() {
        let json = #"{"name": "Net", "source": "DMG", "trapHazType": "CMPX", "initiative": 4, "entries": []}"#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Trap.self, from: Data(json.utf8))
        }
    }
}
