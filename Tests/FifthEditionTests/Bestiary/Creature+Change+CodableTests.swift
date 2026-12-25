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
    func `Codes the changes to single values`() throws {
        try testCodable(json: """
        {
            "hp": [{"mode": "scalarMultProp", "prop": "average", "scalar": 0.5, "floor": true}],
            "save": [{"mode": "scalarAddProp", "prop": "*", "scalar": -2}],
            "skill": ["remove"],
            "spellcasting": [{"mode": "scalarAddDc", "scalar": -2}]
        }
        """, value: Creature.Change(
            hitPoints: [.multiplyAverage(by: 0.5, roundingDown: true)],
            savingThrows: [.add(-2)],
            skills: [.removeAll],
            spellcasting: [.each(.text(.addToDC(-2)))],
        ))
    }

    @Test
    func `Codes removing the note about the size`() throws {
        try testCodable(json: """
        {"sizeNote": ["remove"], "_": [{"mode": "maxSize", "max": "L"}]}
        """, value: Creature.Change(size: [.removeNote, .limit(to: .large)]))
    }

    @Test
    func `Codes changes under _ after their property's changes`() throws {
        try testCodable(json: """
        {
            "skill": [{"mode": "scalarAddProp", "prop": "*", "scalar": -2}],
            "_": [
                {"mode": "addSkills", "skills": {"perception": 1}},
                {"mode": "addSaves", "saves": {"con": 2}},
                {"mode": "addSenses", "senses": [{"type": "darkvision", "range": 60}]},
                {"mode": "addSpells", "name": "Innate Spellcasting", "will": ["{@spell darkness}"]},
                {"mode": "replaceSpells", "spells": {"3": [{"replace": "{@spell fly}", "with": ["{@spell sending}"]}]}},
                {"mode": "maxSize", "max": "L"},
                {"mode": "scalarMultXp", "scalar": 0.5, "floor": true}
            ]
        }
        """, value: Creature.Change(
            size: [.limit(to: .large)],
            savingThrows: [.addProficiency([.constitution: .expertise])],
            skills: [.add(-2), .addProficiency([.perception: .proficient])],
            senses: [.append([.sense(.darkvision, range: 60)])],
            challenge: [.multiplyExperiencePoints(by: 0.5, roundingDown: true)],
            spellcasting: [
                .change(.named("Innate Spellcasting"), .append([.will: [.always: ["{@spell darkness}"]]])),
                .change(.index(0), .replace([
                    .spells: [.slots(level: 3...3, slots: 0): [
                        SpellReplacement("{@spell fly}", with: ["{@spell sending}"]),
                    ]],
                ])),
            ],
        ))
    }

    @Test(arguments: ["_", "spellcasting", "Spellcasting"])
    func `Decodes a change to spells under any key`(key: String) throws {
        #expect(try JSONDecoder().decode(Creature.Change.self, from: Data("""
        {"\(key)": {"mode": "addSpells", "spells": {"1": {"spells": ["{@spell mage armor}"]}}}}
        """.utf8)) == Creature.Change(spellcasting: [
            .change(.index(0), .append([.spells: [.slots(level: 1...1, slots: 0): ["{@spell mage armor}"]]])),
        ]))
    }

    @Test
    func `Decodes a change to skills beside text changes`() throws {
        #expect(try JSONDecoder().decode(Creature.Change.self, from: Data("""
        {
            "*": [
                {"mode": "replaceTxt", "replace": "goblin", "with": "hobgoblin"},
                {"mode": "addSkills", "skills": {"religion": 1}}
            ],
            "skill": {"mode": "scalarAddProp", "prop": "*", "scalar": -2}
        }
        """.utf8)) == Creature.Change(
            skills: [.add(-2), .addProficiency([.religion: .proficient])],
            entries: [.replace(Replacement("goblin", replacement: "hobgoblin"))],
        ))
    }

    @Test
    func `Decodes setting a property to null as removing every item`() throws {
        #expect(try JSONDecoder().decode(Creature.Change.self, from: Data("""
        {
            "languages": [{"mode": "appendArr", "items": ["Sylvan"]}],
            "_": {"mode": "setProp", "prop": "languages", "value": null}
        }
        """.utf8)) == Creature.Change(languages: [.append(["Sylvan"]), .removeAll]))
    }

    @Test
    func `Encoding throws on a change after one under _`() {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(Creature.Change(skills: [.addProficiency([.perception: .proficient]), .add(-2)]))
        }
    }

    @Test
    func `Decodes a single change under _`() throws {
        #expect(try JSONDecoder().decode(Creature.Change.self, from: Data("""
        {"_": {"mode": "maxSize", "max": "L"}}
        """.utf8)) == Creature.Change(size: [.limit(to: .large)]))
    }

    @Test
    func `Setting a value other than null throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Creature.Change.self, from: Data("""
            {"_": {"mode": "setProp", "prop": "languages", "value": ["Common"]}}
            """.utf8))
        }
    }

    @Test
    func `Unknown mode under _ throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Creature.Change.self, from: Data("""
            {"_": {"mode": "addTelepathy", "range": 60}}
            """.utf8))
        }
    }

    @Test
    func `Codes no changes`() throws {
        try testCodable(json: "{}", value: Creature.Change())
    }

    @Test
    func `Codes changes to tags`() throws {
        try testCodable(json: """
        {
            "traitTags": [{"mode": "appendArr", "items": ["Fey Ancestry"]}],
            "actionTags": [{"mode": "removeArr", "items": ["Parry"]}],
            "languageTags": [{"mode": "appendIfNotExistsArr", "items": ["LF"]}],
            "senseTags": [{"mode": "appendArr", "items": ["D"]}],
            "spellcastingTags": [{"mode": "appendArr", "items": ["CD"]}],
            "damageTags": [{"mode": "appendIfNotExistsArr", "items": ["A"]}],
            "damageTagsSpell": [{"mode": "appendArr", "items": ["F"]}],
            "damageTagsLegendary": ["remove"],
            "attachedItems": [{"mode": "removeArr", "items": ["longbow|phb"]}],
            "conditionInflict": [{"mode": "appendArr", "items": ["charmed"]}],
            "conditionInflictLegendary": ["remove"],
            "conditionInflictSpell": [{"mode": "removeArr", "items": ["prone"]}],
            "savingThrowForced": [{"mode": "appendArr", "items": ["dexterity"]}],
            "savingThrowForcedLegendary": ["remove"],
            "savingThrowForcedSpell": [{"mode": "removeArr", "items": ["wisdom"]}]
        }
        """, value: Creature.Change(
            spellcastingTags: [.append([.druid])],
            traitTags: [.append([.feyAncestry])],
            actionTags: [.remove([.parry])],
            senseTags: [.append([.darkvision])],
            languageTags: [.append([.languagesKnownInLife], ifMissing: true)],
            damageDealt: [.append([.acid], ifMissing: true)],
            damageDealtSpell: [.append([.fire])],
            damageDealtLegendary: [.removeAll],
            conditionInflict: [.append([.charmed])],
            conditionInflictLegendary: [.removeAll],
            conditionInflictSpell: [.remove([.prone])],
            savingThrowForced: [.append([.dexterity])],
            savingThrowForcedLegendary: [.removeAll],
            savingThrowForcedSpell: [.remove([.wisdom])],
            equipment: [.remove(["longbow|phb"])],
        ))
    }

    @Test
    func `Changes to variants`() throws {
        try testCodable(json: #"{"variant": ["remove"]}"#, value: Creature.Change(variants: [.removeAll]))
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
