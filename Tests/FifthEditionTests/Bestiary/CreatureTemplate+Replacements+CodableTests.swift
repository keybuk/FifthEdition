//
//  CreatureTemplate+Replacements+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureTemplateReplacementsCodableTests {
    /// Decodes replacements.
    /// - Parameter json: Data of the replacements.
    /// - Returns: The decoded replacements.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String) throws -> CreatureTemplate.Replacements {
        try JSONDecoder().decode(CreatureTemplate.Replacements.self, from: Data(json.utf8))
    }

    @Test
    func `Replacements of every value`() throws {
        try testCodable(json: """
        {
            "size": ["M"],
            "type": {"type": "humanoid", "tags": ["aarakocra"]},
            "speed": {"walk": 30, "fly": 50},
            "int": 10,
            "legendaryGroup": {"name": "Shadow Dragon", "source": "FTD"}
        }
        """, value: CreatureTemplate.Replacements(
            size: [.medium],
            type: Creature.Types(.humanoid, tags: ["aarakocra"]),
            speeds: [.walk: [30], .fly: [50]],
            intelligence: 10,
            legendaryGroup: Creature.LegendaryGroup(name: "Shadow Dragon", source: "FTD"),
        ))
    }

    @Test
    func `Empty replacements`() throws {
        try testCodable(json: "{}", value: CreatureTemplate.Replacements())
    }

    @Test
    func `Replacement of another creature key throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {"str": 10}
            """)
        }
    }

    @Test
    func `Replacement of an unknown key throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {"SpideySense": 10}
            """)
        }
    }
}
