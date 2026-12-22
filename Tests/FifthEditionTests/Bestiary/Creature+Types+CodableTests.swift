//
//  Creature+Types+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureTypesCodableTests {
    @Test
    func `Type as a string`() throws {
        try testCodable(json: #""beast""#, value: Creature.Types(.beast))
    }

    @Test
    func `Type as an object`() throws {
        try testCodable(json: """
        {"type": "humanoid", "tags": ["goblinoid"], "swarmSize": "T", "note": "(see below)", "typeHidden": true}
        """, value: Creature.Types(.humanoid,
                                   tags: ["goblinoid"],
                                   note: "(see below)",
                                   swarmSize: .tiny,
                                   isHidden: true))
    }

    @Test
    func `Type as a choice`() throws {
        try testCodable(json: """
        {"type": {"choose": ["celestial", "fiend"]}}
        """, value: [.celestial, .fiend] as Creature.Types)
    }

    @Test
    func `Unknown type codes as written`() throws {
        try testCodable(json: #""SpideySense""#, value: Creature.Types(CreatureType(rawValue: "SpideySense")))
    }
}
