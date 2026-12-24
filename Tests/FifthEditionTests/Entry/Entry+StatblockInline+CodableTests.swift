//
//  Entry+StatblockInline+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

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
                style: "inset",
                collapsed: true,
            )),
        )
    }

    @Test(arguments: [
        (
            .action(Action.Rules(name: "Test", source: "HB", entries: ["Text."])),
            "action",
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .background(Background(name: "Test", source: "HB")),
            "background",
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .characterOption(CharacterOption(name: "Test", source: "HB")),
            "charoption",
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .condition(Condition.Rules(name: "Test", source: "HB", entries: ["Text."])),
            "condition",
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .disease(Disease.Rules(name: "Test", source: "HB", entries: ["Text."])),
            "disease",
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .feat(Feat(name: "Test", source: "HB")),
            "feat",
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .hazard(Hazard(name: "Test", source: "HB", entries: ["Text."])),
            "hazard",
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .item(Item(name: "Test", source: "HB")),
            "item",
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .language(Language.Rules(name: "Test", source: "HB")),
            "language",
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .legendaryGroup(LegendaryGroup("Test", source: "HB")),
            "legendaryGroup",
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .object(Object(name: "Test", source: "HB", type: .unknown)),
            "object",
            #"{"name": "Test", "source": "HB", "objectType": "U"}"#,
        ),
        (
            .optionalFeature(OptionalFeature(name: "Test", source: "HB")),
            "optionalfeature",
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .rule(Rule(name: "Test", source: "HB", entries: ["Text."])),
            "variantrule",
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .sense(Sense.Rules(name: "Test", source: "HB", entries: ["Text."])),
            "sense",
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .skill(Skill.Rules(name: "Test", source: "HB", entries: ["Text."])),
            "skill",
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .species(Species(name: "Test", source: "HB")),
            "race",
            #"{"name": "Test", "source": "HB"}"#,
        ),
        (
            .status(Status.Rules(name: "Test", source: "HB", entries: ["Text."])),
            "status",
            #"{"name": "Test", "source": "HB", "entries": ["Text."]}"#,
        ),
        (
            .table(Table(
                name: "Test",
                source: "HB",
                content: .table(.init(colLabels: [.string("A")], rows: [.cells(["B"])])),
            )),
            "table",
            #"{"name": "Test", "source": "HB", "colLabels": ["A"], "rows": [["B"]]}"#,
        ),
        (
            .trap(Trap(name: "Test", source: "HB", type: .mechanical, entries: ["Text."])),
            "trap",
            #"{"name": "Test", "source": "HB", "trapHazType": "MECH", "entries": ["Text."]}"#,
        ),
        (
            .vehicle(.ship(Ship(name: "Test", source: "HB"))),
            "vehicle",
            #"{"name": "Test", "source": "HB", "vehicleType": "SHIP"}"#,
        ),
        (
            .vehicleUpgrade(VehicleUpgrade(name: "Test", source: "HB")),
            "vehicleUpgrade",
            #"{"name": "Test", "source": "HB"}"#,
        ),
    ] as [(Entry.StatblockInline.Content, String, String)])
    func `Inline statblock entry of each type`(
        statblock: Entry.StatblockInline.Content,
        statblockType: String,
        statblockData: String,
    ) throws {
        #expect(statblock.statblockType == statblockType)
        try testCodable(
            json: """
            {
                "type": "statblockInline",
                "statblockType": "\(statblockType)",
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
    func `Inline statblock entry of other type`() throws {
        try testCodable(
            json: """
            {
                "type": "statblockInline",
                "statblockType": "recipe",
                "statblockData": {
                    "name": "Boiled Eggs",
                    "source": "HB"
                },
                "style": "inset"
            }
            """,
            value: Entry.statblockInline(.init(.other("recipe"), style: "inset")),
            encodedJson: """
            {
                "type": "statblockInline",
                "statblockType": "recipe",
                "style": "inset"
            }
            """,
        )
    }
}
