//
//  Creature+Change+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureChangeCodableTests {
    @Test
    func `Codes each property's changes`() throws {
        let json = """
        {
            "resist": [{"mode": "appendArr", "items": ["fire"]}],
            "conditionImmune": [{"mode": "removeArr", "items": ["charmed"]}],
            "languages": [{"mode": "appendIfNotExistsArr", "items": ["Sylvan"]}],
            "trait": [{"mode": "removeArr", "names": ["Nimble Escape"]}],
            "action": [
                {"mode": "insertArr", "index": 0, "items": [{"name": "Shortbow", "entries": ["Shoots."]}]},
                "remove"
            ],
            "reactionHeader": [{"mode": "appendArr", "items": ["It reacts."]}],
            "miscTags": [{"mode": "appendIfNotExistsArr", "items": ["MW"]}],
            "*": [{"mode": "replaceTxt", "replace": "goblin", "with": "hobgoblin"}]
        }
        """
        try testCodable(json: json, value: Creature.Change(
            damageResistances: [.append([.damage(.fire)])],
            conditionImmunities: [.remove([.condition(.charmed)])],
            languages: [.append(["Sylvan"], ifMissing: true)],
            trait: [.removeNamed(["Nimble Escape"])],
            action: [.insert([Creature.Action("Shortbow", entries: ["Shoots."])], at: 0), .removeAll],
            reactionHeader: [.append(["It reacts."])],
            miscTags: [.append([.hasMeleeWeaponAttacks], ifMissing: true)],
            entries: [.replace(Replacement("goblin", replacement: "hobgoblin"))],
        ))
    }

    @Test
    func `Decodes a single change`() throws {
        #expect(try JSONDecoder().decode(Creature.Change.self, from: Data("""
        {"resist": {"mode": "appendArr", "items": "fire"}}
        """.utf8)) == Creature.Change(damageResistances: [.append([.damage(.fire)])]))
    }

    @Test
    func `Codes no changes`() throws {
        try testCodable(json: "{}", value: Creature.Change())
    }

    @Test
    func `Changes to variants are left out`() throws {
        #expect(try JSONDecoder().decode(Creature.Change.self, from: Data("""
        {"variant": "remove"}
        """.utf8)) == Creature.Change())
    }

    @Test
    func `Unknown property throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Creature.Change.self, from: Data("""
            {"tokenCredit": {"mode": "appendArr", "items": "Me"}}
            """.utf8))
        }
    }
}
