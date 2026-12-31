//
//  MagicVariant+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct MagicVariantCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes the rest`() throws {
        let json = #"""
        {
            "magicvariant": [
                {
                    "name": "Studious Blade",
                    "source": "HB",
                    "_copy": {
                        "name": "Weapon of Warning",
                        "source": "DMG",
                        "_mod": {
                            "inherits.classFeatures": "remove",
                            "inherits.srd52": "remove",
                            "inherits.namePrefix": {"mode": "setProp", "value": "Studious "},
                            "inherits.nameSuffix": {"mode": "setProp", "value": " of the Guardian"},
                            "inherits.page": {"mode": "setProp", "value": 132},
                            "inherits.rarity": {"mode": "setProp", "value": "rare"},
                            "inherits.source": {"mode": "setProp", "value": "HB"},
                            "inherits.propertyAdd": {"mode": "appendIfNotExistsArr", "items": "Evo|AU"},
                            "inherits.resist": {"mode": "appendIfNotExistsArr", "items": "fire"},
                            "inherits.entries": {"mode": "appendArr", "items": "It reads."}
                        }
                    },
                    "requires": [{"name": "Greatsword"}]
                },
                {
                    "name": "Weapon of Warning",
                    "edition": "classic",
                    "type": "GV|DMG",
                    "requires": [{"weapon": true}],
                    "excludes": {"net": true},
                    "inherits": {
                        "nameSuffix": " of Warning",
                        "source": "DMG",
                        "page": 213,
                        "srd52": true,
                        "rarity": "uncommon",
                        "reqAttune": true,
                        "classFeatures": ["Pact of the Blade|Warlock||3"],
                        "lootTables": ["Magic Item Table F"],
                        "entries": ["It warns."]
                    }
                }
            ]
        }
        """#
        let variants = try JSONDecoder().decode(
            MagicVariants.self,
            from: Data(json.utf8),
            configuration: MagicVariants.emptyConfiguration(editions: [:]),
        )

        #expect(variants.variants.first == MagicVariant(
            copyOf: "Weapon of Warning|DMG",
            type: Sourced(.genericVariant, source: "DMG"),
            requirements: [.init(names: ["Greatsword"])],
            exclusions: [.init(kinds: [.net])],
            namePrefix: "Studious ",
            nameSuffix: " of the Guardian",
            addedProperties: [Sourced(.evolvingItem, source: "AU")],
            inherited: Item(
                name: "Studious Blade",
                source: "HB",
                page: 132,
                rarity: .rare,
                attunement: .init(requirement: .anyone),
                damageResistances: [.damage(.fire)],
                entries: ["It warns.", "It reads."],
                lootTables: ["Magic Item Table F|DMG"],
            ),
        ))
    }

    @Test(arguments: [
        #"{"inherits.tier": {"mode": "setProp", "value": "major"}}"#,
        #"{"inherits.lootTables": {"mode": "appendArr", "items": "Magic Item Table A"}}"#,
        #"{"inherits.rarity": {"mode": "addProp", "value": "rare"}}"#,
    ])
    func `Copy with a change that isn't known`(change: String) {
        let json = #"""
        {
            "magicvariant": [
                {"name": "New", "source": "HB", "_copy": {"name": "Old", "source": "DMG", "_mod": \#(change)}},
                {"name": "Old", "requires": [{"weapon": true}], "inherits": {"source": "DMG"}}
            ]
        }
        """#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                MagicVariants.self,
                from: Data(json.utf8),
                configuration: MagicVariants.emptyConfiguration(editions: [:]),
            )
        }
    }
}
