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
    func `Decodes each property's changes`() throws {
        let change = try JSONDecoder().decode(Creature.Change.self, from: Data("""
        {
            "resist": {"mode": "appendArr", "items": "fire"},
            "conditionImmune": [{"mode": "removeArr", "items": "charmed"}],
            "languages": {"mode": "appendIfNotExistsArr", "items": ["Sylvan"]},
            "trait": {"mode": "removeArr", "names": "Nimble Escape"},
            "action": [{"mode": "prependArr", "items": {"name": "Shortbow", "entries": ["Shoots."]}}, "remove"],
            "reactionHeader": {"mode": "appendArr", "items": "It reacts."},
            "miscTags": {"mode": "appendIfNotExistsArr", "items": "MW"},
            "*": {"mode": "replaceTxt", "replace": "goblin", "with": "hobgoblin"}
        }
        """.utf8))
        #expect(change == Creature.Change(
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
    func `Decodes no changes`() throws {
        #expect(try JSONDecoder().decode(Creature.Change.self, from: Data("{}".utf8)) == Creature.Change())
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
