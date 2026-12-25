//
//  Copy+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CopyCodableTests {
    static func decode(_ json: String) throws -> Copy<Creature> {
        try JSONDecoder().decode(Copy<Creature>.self, from: Data(json.utf8))
    }

    @Test
    func `Copy decodes the parent`() throws {
        #expect(try Self.decode(#"{"name": "Goblin", "source": "MM"}"#) == Copy(UID("Goblin", source: "MM")))
    }

    @Test
    func `Copy decodes templates and preserved properties`() throws {
        let json = #"""
        {
            "name": "Goblin",
            "source": "MM",
            "_templates": [{"name": "Zombie", "source": "HB"}, {"name": "Giant", "source": "HB"}],
            "_preserve": {"page": true, "familiar": true}
        }
        """#
        #expect(try Self.decode(json) == Copy(UID("Goblin", source: "MM"),
                                              templates: [UID("Zombie", source: "HB"), UID("Giant", source: "HB")],
                                              preserve: [.page, .canBeFamiliar]))
    }

    @Test
    func `Copy decodes * as every preserved property`() throws {
        let json = #"{"name": "Goblin", "source": "MM", "_preserve": {"*": true}}"#
        #expect(try Self.decode(json).preserve == Set(Creature.PreservableProperty.allCases))
    }

    @Test
    func `Copy leaves out preserved properties that every copy takes`() throws {
        let json = #"""
        {"name": "Goblin", "source": "MM", "_preserve": {"fluff": true, "page": true, "tokenHref": true}}
        """#
        #expect(try Self.decode(json).preserve == [.page])
    }

    @Test
    func `Copy throws on an unknown preserved property`() {
        let json = #"{"name": "Goblin", "source": "MM", "_preserve": {"armorClass": true}}"#
        #expect(throws: DecodingError.self) {
            try Self.decode(json)
        }
    }
}
