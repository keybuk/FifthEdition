//
//  Entry+StatblockInline+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct EntryStatblockInlineCodableTests {
    @Test
    func `Inline creature statblock entry`() throws {
        try testCodable(
            json: """
            {
                "type": "statblockInline",
                "statblockType": "monster",
                "dependencies": ["XDMG"],
                "statblockData": {
                    "name": "Gremlin",
                    "source": "XDMG",
                    "size": ["S"],
                    "type": "monstrosity"
                },
                "style": "inset",
                "collapsed": true
            }
            """,
            value: Entry.statblockInline(.init(
                .creature(Creature(
                    name: "Gremlin",
                    source: "XDMG",
                    size: [.small],
                    type: [.monstrosity],
                )),
                dependencies: ["XDMG"],
                style: .inset,
                collapsed: true,
            )),
        )
    }

    @Test(arguments: [
        (
            .action(Action.Rules(name: "Test", source: "HB", entries: ["Text."])),
            .action,
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .background(Background(name: "Test", source: "HB")),
            .background,
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .boon(Boon(name: "Test", source: "HB", type: .demonic, entries: ["Text."])),
            .boon,
            #"{"name": "Test", "source": "HB", "type": "Demonic", "entries": ["Text."]}"#,
        ),
        (
            .characterOption(CharacterOption(name: "Test", source: "HB")),
            .characterOption,
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .condition(Condition.Rules(name: "Test", source: "HB", entries: ["Text."])),
            .condition,
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .cult(Cult(name: "Test", source: "HB", entries: ["Text."])),
            .cult,
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .deity(Deity(name: "Test", source: "HB", pantheon: .greek)),
            .deity,
            #"{"name": "Test", "source": "HB", "pantheon": "Greek"}"#,
        ),
        (
            .disease(Disease.Rules(name: "Test", source: "HB", entries: ["Text."])),
            .disease,
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .feat(Feat(name: "Test", source: "HB")),
            .feat,
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .hazard(Hazard(name: "Test", source: "HB", entries: ["Text."])),
            .hazard,
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .item(Item(name: "Test", source: "HB")),
            .item,
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .language(Language.Rules(name: "Test", source: "HB")),
            .language,
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .legendaryGroup(LegendaryGroup("Test", source: "HB")),
            .legendaryGroup,
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .object(Object(name: "Test", source: "HB", type: .unknown)),
            .object,
            #"{"name": "Test", "source": "HB", "objectType": "U"}"#,
        ),
        (
            .optionalFeature(OptionalFeature(name: "Test", source: "HB")),
            .optionalFeature,
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .psionic(Psionic(name: "Test", source: "HB", type: .talent)),
            .psionic,
            #"{"name": "Test", "source": "HB", "type": "T"}"#,
        ),
        (
            .recipe(Recipe(name: "Test", source: "HB", ingredients: ["Text."], instructions: ["Text."])),
            .recipe,
            #"{"name": "Test", "source": "HB", "ingredients": ["Text."], "instructions": ["Text."]}"#,
        ),
        (
            .reward(Reward(name: "Test", source: "HB", type: .charm, entries: ["Text."])),
            .reward,
            #"{"name": "Test", "source": "HB", "type": "Charm", "entries": ["Text."]}"#,
        ),
        (
            .rule(Rule(name: "Test", source: "HB", entries: ["Text."])),
            .rule,
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .sense(Sense.Rules(name: "Test", source: "HB", entries: ["Text."])),
            .sense,
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .skill(Skill.Rules(name: "Test", source: "HB", entries: ["Text."])),
            .skill,
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .species(Species(name: "Test", source: "HB")),
            .species,
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .status(Status.Rules(name: "Test", source: "HB", entries: ["Text."])),
            .status,
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .table(Table(
                name: "Test",
                source: "HB",
                content: .table(.init(colLabels: [.string("A")], rows: [.cells(["B"])])),
            )),
            .table,
            #"{"name": "Test", "source": "HB", "colLabels": ["A"], "rows": [["B"]]}"#,
        ),
        (
            .trap(Trap(name: "Test", source: "HB", type: .mechanical, entries: ["Text."])),
            .trap,
            #"{"name": "Test", "source": "HB", "trapHazType": "MECH", "entries": ["Text."]}"#,
        ),
        (
            .vehicle(.ship(.init(name: "Test", source: "HB"))),
            .vehicle,
            #"{"name": "Test", "source": "HB", "vehicleType": "SHIP"}"#,
        ),
        (
            .vehicleUpgrade(VehicleUpgrade(name: "Test", source: "HB")),
            .vehicleUpgrade,
            #"{"name": "Test", "source": "HB"}"#,
        ),
    ] as [(Entry.StatblockInline.Content, Entity, String)])
    func `Inline statblock entry of each type`(
        statblock: Entry.StatblockInline.Content,
        entity: Entity,
        statblockData: String,
    ) throws {
        #expect(statblock.entity == entity)
        #expect(statblock.content.uid == "Test|HB")
        try testCodable(
            json: """
            {
                "type": "statblockInline",
                "statblockType": "\(entity.rawValue)",
                "statblockData": \(statblockData)
            }
            """,
            value: Entry.statblockInline(.init(statblock)),
        )
    }

    @Test
    func `Inline spell statblock entry`() throws {
        try testCodable(
            json: """
            {
                "type": "statblockInline",
                "statblockType": "spell",
                "statblockData": {
                    "name": "Acid Splash",
                    "source": "XPHB",
                    "level": 0,
                    "school": "V",
                    "time": [{"number": 1, "unit": "action"}],
                    "range": {"type": "point", "distance": {"type": "feet", "amount": 60}},
                    "duration": [{"type": "instant"}],
                    "entries": []
                }
            }
            """,
            value: Entry.statblockInline(.init(.spell(Spell(
                name: "Acid Splash",
                source: "XPHB",
                level: 0,
                school: .evocation,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.point, distance: .feet(60)),
                duration: [EffectDuration(.instant)],
                entries: [],
            )))),
        )
    }

    @Test
    func `Inline statblock entry of a copy`() throws {
        let json = """
        {
            "type": "statblockInline",
            "statblockType": "monster",
            "statblockData": {
                "name": "Goblin Cook",
                "source": "HB",
                "_copy": {
                    "name": "Goblin",
                    "source": "MM",
                    "_mod": {
                        "action": {"mode": "removeArr", "names": "Scimitar"}
                    }
                }
            }
        }
        """
        let entry = try JSONDecoder().decode(Entry.self, from: Data(json.utf8))
        #expect(entry == .statblockInline(.init(
            .creature(Creature(name: "Goblin Cook", source: "HB")),
            copyOf: "Goblin|MM",
        )))
    }

    @Test
    func `Inline statblock entry of a copy that was encoded`() throws {
        try testCodable(
            json: """
            {
                "type": "statblockInline",
                "statblockType": "monster",
                "statblockData": {
                    "name": "Goblin Cook",
                    "source": "HB"
                },
                "_copyOf": {
                    "name": "Goblin",
                    "source": "MM"
                }
            }
            """,
            value: Entry.statblockInline(.init(
                .creature(Creature(name: "Goblin Cook", source: "HB")),
                copyOf: "Goblin|MM",
            )),
        )
    }

    @Test
    func `Unknown inline statblock is not decoded`() {
        let json = """
        {
            "type": "statblockInline",
            "statblockType": "citation",
            "statblockData": {
                "name": "Test",
                "source": "HB"
            }
        }
        """
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data(json.utf8))
        }
    }
}
