//
//  CreatureTemplate+Prerequisite+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureTemplatePrerequisiteCodableTests {
    /// Decodes a prerequisite.
    /// - Parameter json: Data of the prerequisite.
    /// - Returns: The decoded prerequisite.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String) throws -> CreatureTemplate.Prerequisite {
        try JSONDecoder().decode(CreatureTemplate.Prerequisite.self, from: Data(json.utf8))
    }

    @Test
    func `Prerequisite of every part`() throws {
        try testCodable(json: """
        {"size": {"min": "S", "max": "H"}, "type": {"oneOf": ["beast", "plant"]}, "int": {"min": 2, "max": 3}}
        """, value: CreatureTemplate.Prerequisite(size: .small ... .huge,
                                                  types: [.beast, .plant],
                                                  abilities: [.intelligence: 2...3]))
    }

    @Test
    func `Prerequisite fills a missing bound with the limit`() throws {
        try testCodable(json: """
        {"size": {"min": "L"}, "str": {"min": 18}, "cha": {"max": 6}}
        """, value: CreatureTemplate.Prerequisite(size: .large ... .gargantuan,
                                                  abilities: [.strength: 18...30, .charisma: 1...6]))
    }

    @Test
    func `Empty prerequisite`() throws {
        try testCodable(json: "{}", value: CreatureTemplate.Prerequisite())
    }

    @Test
    func `Unknown prerequisite throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {"alignment": {"oneOf": ["L"]}}
            """)
        }
    }
}
