//
//  CreatureTemplate+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureTemplateCodableTests {
    /// Decodes a template.
    /// - Parameter json: Data of the template.
    /// - Returns: The decoded template.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String) throws -> CreatureTemplate {
        try JSONDecoder().decode(CreatureTemplate.self, from: Data(json.utf8))
    }

    @Test
    func `Template with minimal fields`() throws {
        try testCodable(json: """
        {"name": "Zombie", "source": "HB", "apply": {}}
        """, value: CreatureTemplate("Zombie", source: "HB"))
    }

    @Test
    func `Template with typical fields`() throws {
        try testCodable(json: """
        {
            "name": "Awakened",
            "alias": ["Awoken"],
            "source": "PHB",
            "page": 216,
            "ref": "{@spell Awaken}",
            "prerequisite": {"size": {"max": "H"}, "type": {"oneOf": ["beast", "plant"]}, "int": {"max": 3}},
            "apply": {
                "_root": {"int": 10},
                "_mod": {
                    "languages": [{"mode": "appendIfNotExistsArr", "items": ["one language known by its creator"]}]
                }
            }
        }
        """, value: CreatureTemplate(
            "Awakened",
            alias: ["Awoken"],
            source: "PHB",
            page: 216,
            origin: .content(.spell, name: "Awaken", source: nil),
            prerequisite: CreatureTemplate.Prerequisite(size: .tiny ... .huge,
                                                        types: [.beast, .plant],
                                                        abilities: [.intelligence: 1...3]),
            replacements: CreatureTemplate.Replacements(intelligence: 10),
            changes: Creature.Change(languages: [.append(["one language known by its creator"], ifMissing: true)]),
        ))
    }

    @Test
    func `Template from a species`() throws {
        try testCodable(json: """
        {"name": "Aarakocra", "source": "DMG", "ref": "{@race Aarakocra|DMG}", "apply": {}}
        """, value: CreatureTemplate("Aarakocra",
                                     source: "DMG",
                                     origin: .content(.species, name: "Aarakocra", source: "DMG")))
    }

    @Test
    func `Template with a ref that isn't a single reference throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {"name": "Aarakocra", "source": "DMG", "ref": "See {@race Aarakocra|DMG}", "apply": {}}
            """)
        }
    }

    @Test
    func `Template with a minimum challenge rating`() throws {
        try testCodable(json: """
        {"name": "Mythic", "source": "HB", "crMin": "8", "apply": {}}
        """, value: CreatureTemplate("Mythic",
                                     source: "HB",
                                     prerequisite: CreatureTemplate.Prerequisite(challengeRating: .cr(8) ... .cr(30))))
    }

    @Test
    func `Template with a maximum challenge rating`() throws {
        try testCodable(json: """
        {"name": "Minion", "source": "HB", "crMax": "1/2", "apply": {}}
        """, value: CreatureTemplate("Minion",
                                     source: "HB",
                                     prerequisite: CreatureTemplate
                                         .Prerequisite(challengeRating: .cr(0) ... .cr(1 / 2))))
    }

    @Test
    func `Template with any challenge rating`() throws {
        try testCodable(json: """
        {"name": "Mythic", "source": "HB", "crMin": "0", "apply": {}}
        """, value: CreatureTemplate("Mythic",
                                     source: "HB",
                                     prerequisite: CreatureTemplate.Prerequisite(challengeRating: .cr(0) ... .cr(30))))
    }

    @Test
    func `Template that is a copy decodes the keys it states`() throws {
        let template = try Self.decode("""
        {"name": "Hill Dwarf", "source": "PHB", "_copy": {"name": "Mountain Dwarf", "source": "PHB"}}
        """)
        #expect(template == CreatureTemplate("Hill Dwarf", source: "PHB"))
    }
}
