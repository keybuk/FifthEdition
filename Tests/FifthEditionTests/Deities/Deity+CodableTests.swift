//
//  Deity+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DeityCodableTests {
    @Test
    func `Deity with only its identity`() throws {
        try testCodable(
            json: """
            {
                "name": "Tyr",
                "pantheon": "Norse",
                "source": "PHB"
            }
            """,
            value: Deity(name: "Tyr", source: "PHB", pantheon: .norse),
        )
    }

    @Test
    func `Deity that is a copy`() throws {
        try testCodable(
            json: """
            {
                "name": "Tyr",
                "pantheon": "Forgotten Realms",
                "source": "HB",
                "_copyOf": {
                    "name": "Tyr",
                    "pantheon": "Norse",
                    "source": "PHB"
                }
            }
            """,
            value: Deity(name: "Tyr", source: "HB", copyOf: "Tyr|Norse|PHB", pantheon: .forgottenRealms),
        )
    }

    @Test
    func `Deity with every property`() throws {
        try testCodable(
            json: """
            {
                "name": "Bane",
                "alias": ["Lord Bane"],
                "reprintAlias": "The Strife Emperor",
                "alignment": ["L", "E"],
                "title": "God of tyranny",
                "pantheon": "Forgotten Realms",
                "category": "The Dead Three",
                "domains": ["Order", "War"],
                "province": "Conquest, tyranny",
                "symbol": "Upright black hand, thumb {@i and} fingers together",
                "dogma": "Obey.",
                "favoredWeapons": "Morningstar",
                "plane": "Acheron (Avalas)",
                "worshipers": "Conquerors, tyrants",
                "customProperties": {
                    "Favored Animal": "Wolf"
                },
                "source": "HB",
                "entries": ["Bane has a simple ethos."],
                "page": 26,
                "additionalSources": [{"source": "XGE", "page": 19}],
                "altNames": ["The Lord of Darkness", "The Black Hand"],
                "symbolImg": {
                    "type": "image",
                    "href": {
                        "type": "internal",
                        "path": "deities/SCAG/Symbol of Bane.webp"
                    }
                },
                "srd": true,
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "legacy": true,
                "customExtensionOf": "Bane|Forgotten Realms|SCAG",
                "piety": true
            }
            """,
            value: Deity(
                name: "Bane",
                alias: ["Lord Bane"],
                title: "God of tyranny",
                alternateNames: ["The Lord of Darkness", "The Black Hand"],
                source: "HB",
                page: 26,
                srd: .present,
                srd52: .present,
                basicRules: .present,
                basicRules2024: .present,
                isLegacy: true,
                additionalSources: [Citation("XGE", page: 19)],
                reprintAlias: "The Strife Emperor",
                extensionOf: "Bane|Forgotten Realms|SCAG",
                alignment: [.lawfulEvil],
                category: "The Dead Three",
                customProperties: ["Favored Animal": "Wolf"],
                dogma: "Obey.",
                domains: [.war, .order],
                favoredWeapons: "Morningstar",
                hasPiety: true,
                pantheon: .forgottenRealms,
                plane: "Acheron (Avalas)",
                province: "Conquest, tyranny",
                symbol: "Upright black hand, thumb {@i and} fingers together",
                worshipers: "Conquerors, tyrants",
                entries: ["Bane has a simple ethos."],
                symbolImage: .init(href: .path("deities/SCAG/Symbol of Bane.webp")),
            ),
        )
    }

    @Test(arguments: [
        // No pantheon.
        #"{"name": "Tyr", "source": "PHB"}"#,
        // Symbol that isn't an image.
        #"{"name": "Tyr", "pantheon": "Norse", "source": "PHB", "symbolImg": "Sword"}"#,
        // Extends a deity with no name.
        #"{"name": "Tyr", "pantheon": "Norse", "source": "PHB", "customExtensionOf": "|Norse|PHB"}"#,
    ])
    func `Deity that isn't valid throws`(json: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Deity.self, from: Data(json.utf8))
        }
    }
}
