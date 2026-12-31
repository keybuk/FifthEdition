//
//  CreatureTemplates+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureTemplatesCodableTests {
    /// Decodes a collection of templates.
    /// - Parameter json: Data of the collection.
    /// - Returns: The decoded collection.
    /// - Throws: Any error from decoding.
    static func decode(_ json: String) throws -> CreatureTemplates {
        try JSONDecoder().decode(CreatureTemplates.self, from: Data(json.utf8), configuration: [:])
    }

    @Test
    func `Templates with metadata`() throws {
        let templates = try Self.decode("""
        {
            "_meta": {"internalCopies": ["monsterTemplate"]},
            "monsterTemplate": [{"name": "Awakened", "source": "PHB", "apply": {}}]
        }
        """)
        #expect(templates.templates == [CreatureTemplate("Awakened", source: "PHB")])
        #expect(templates.meta != nil)
    }

    @Test
    func `Copy of a later template is resolved`() throws {
        let templates = try Self.decode("""
        {
            "monsterTemplate": [
                {
                    "name": "Hill Dwarf",
                    "source": "PHB",
                    "_copy": {
                        "name": "Mountain Dwarf",
                        "source": "PHB",
                        "_mod": {
                            "_": {
                                "mode": "setProp",
                                "prop": "apply._root.type",
                                "value": {"type": "humanoid", "tags": [{"tag": "dwarf", "prefix": "Hill"}]}
                            }
                        },
                        "_preserve": {"page": true}
                    }
                },
                {
                    "name": "Mountain Dwarf",
                    "source": "PHB",
                    "page": 20,
                    "ref": "{@race Dwarf (Mountain)|PHB}",
                    "apply": {
                        "_root": {"size": ["M"], "type": {"type": "humanoid", "tags": ["dwarf"]}},
                        "_mod": {"languages": {"mode": "appendIfNotExistsArr", "items": "Dwarvish"}}
                    }
                }
            ]
        }
        """)
        let hillDwarf = templates.templates[0]
        #expect(hillDwarf.name == "Hill Dwarf")
        #expect(hillDwarf.page == 20)
        #expect(hillDwarf.origin == .content(.species, name: "Dwarf (Mountain)", source: "PHB"))
        #expect(hillDwarf.replacements == CreatureTemplate.Replacements(
            size: [.medium],
            type: CreatureTypes(.humanoid, tags: [FifthEdition.Tag("dwarf", prefix: "Hill")]),
        ))
        #expect(hillDwarf.changes == templates.templates[1].changes)
    }

    @Test
    func `Copy leaves out the page it doesn't preserve`() throws {
        let templates = try Self.decode("""
        {
            "monsterTemplate": [
                {"name": "Mountain Dwarf", "source": "PHB", "page": 20, "apply": {}},
                {"name": "Hill Dwarf", "source": "PHB", "_copy": {"name": "Mountain Dwarf", "source": "PHB"}}
            ]
        }
        """)
        #expect(templates.templates[1].page == nil)
    }

    @Test
    func `Copy encodes complete`() throws {
        let templates = try Self.decode("""
        {
            "monsterTemplate": [
                {"name": "Mountain Dwarf", "source": "PHB", "page": 20, "apply": {"_root": {"size": ["M"]}}},
                {"name": "Hill Dwarf", "source": "PHB", "_copy": {"name": "Mountain Dwarf", "source": "PHB"}}
            ]
        }
        """)
        let json = try String(decoding: JSONEncoder().encode(templates), as: UTF8.self)
        #expect(!json.contains("_copy"))
        #expect(try Self.decode(json) == templates)
    }

    @Test
    func `Copy that changes another property throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {
                "monsterTemplate": [
                    {"name": "Mountain Dwarf", "source": "PHB", "apply": {}},
                    {
                        "name": "Hill Dwarf",
                        "source": "PHB",
                        "_copy": {
                            "name": "Mountain Dwarf",
                            "source": "PHB",
                            "_mod": {"_": {"mode": "setProp", "prop": "apply._root.size", "value": ["S"]}}
                        }
                    }
                ]
            }
            """)
        }
    }

    @Test
    func `Copy with another change throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {
                "monsterTemplate": [
                    {"name": "Mountain Dwarf", "source": "PHB", "apply": {}},
                    {
                        "name": "Hill Dwarf",
                        "source": "PHB",
                        "_copy": {
                            "name": "Mountain Dwarf",
                            "source": "PHB",
                            "_mod": {"languages": {"mode": "appendArr", "items": "Common"}}
                        }
                    }
                ]
            }
            """)
        }
    }

    @Test
    func `Copy of a missing template throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {
                "monsterTemplate": [
                    {"name": "Hill Dwarf", "source": "PHB", "_copy": {"name": "Mountain Dwarf", "source": "PHB"}}
                ]
            }
            """)
        }
    }

    @Test
    func `Copy that leads back to itself throws`() {
        #expect(throws: DecodingError.self) {
            try Self.decode("""
            {
                "monsterTemplate": [
                    {"name": "Hill Dwarf", "source": "PHB", "_copy": {"name": "Mountain Dwarf", "source": "PHB"}},
                    {"name": "Mountain Dwarf", "source": "PHB", "_copy": {"name": "Hill Dwarf", "source": "PHB"}}
                ]
            }
            """)
        }
    }
}
