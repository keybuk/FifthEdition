//
//  Entry+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import Testing
@testable import FifthEdition

struct MediaHrefCodableTests {
    @Test
    func `Internal path`() throws {
        try testCodable(
            json: """
            {
                "type": "internal",
                "path": "bestiary/aboleth.mp3"
            }
            """,
            value: MediaHref.path("bestiary/aboleth.mp3"),
        )
    }

    @Test
    func `Internal path without type`() throws {
        try testCodable(
            json: """
            {
                "path": "bestiary/aboleth.mp3"
            }
            """,
            value: MediaHref.path("bestiary/aboleth.mp3"),
            encodedJson: """
            {
                "type": "internal",
                "path": "bestiary/aboleth.mp3"
            }
            """,
        )
    }

    @Test
    func `External URL`() throws {
        try testCodable(
            json: """
            {
                "type": "external",
                "url": "https://5e.tools/bestiary/aboleth.mp3"
            }
            """,
            value: MediaHref.url(
                #require(URL(string: "https://5e.tools/bestiary/aboleth.mp3")),
            ),
        )
    }

    @Test
    func `External URL without type`() throws {
        try testCodable(
            json: """
            {
                "url": "https://5e.tools/bestiary/aboleth.mp3"
            }
            """,
            value: MediaHref.url(#require(URL(string: "https://5e.tools/bestiary/aboleth.mp3"))),
            encodedJson: """
            {
                "type": "external",
                "url": "https://5e.tools/bestiary/aboleth.mp3"
            }
            """,
        )
    }
}

struct EntryCodableTests {
    @Test
    func `String entry`() throws {
        try testCodable(
            json: """
            "The {@creature goblin} attacks."
            """,
            value: Entry.string("The {@creature goblin} attacks."),
        )
    }

    @Test
    func `Integer entry`() throws {
        try testCodable(
            json: """
            42
            """,
            value: Entry.integer(42),
        )
    }

    @Test
    func `Entries entry`() throws {
        try testCodable(
            json: """
            {
                "type": "entries",
                "name": "Sunlight Sensitivity",
                "entries": [
                    "While in sunlight, the kobold has disadvantage on attack rolls.",
                    {
                        "type": "entries",
                        "entries": [
                            "Nested paragraph."
                        ]
                    }
                ]
            }
            """,
            value: Entry.entries(.init(
                name: "Sunlight Sensitivity",
                entries: [
                    "While in sunlight, the kobold has disadvantage on attack rolls.",
                    .entries(.init(entries: ["Nested paragraph."])),
                ],
            )),
        )
    }

    @Test
    func `Entries with common properties`() throws {
        try testCodable(
            json: """
            {
                "type": "entries",
                "name": "Fireball",
                "entries": [],
                "alias": ["Ball of Fire"],
                "style": "inline",
                "source": "PHB",
                "page": 241,
                "srd": "Fire Ball",
                "srd52": true,
                "basicRules": true,
                "basicRules2024": true,
                "id": "001"
            }
            """,
            value: Entry.entries(.init(
                name: "Fireball",
                source: "PHB",
                page: 241,
                inSrd: .presentAs("Fire Ball"),
                inSrd52: .present,
                inBasicRules: true,
                inBasicRules2024: true,
                id: "001",
                entries: [],
                alias: ["Ball of Fire"],
                style: "inline",
            )),
        )
    }

    @Test
    func `Section entry`() throws {
        try testCodable(
            json: """
            {
                "type": "section",
                "name": "Chapter 1",
                "entries": ["Text."]
            }
            """,
            value: Entry.section(.init(name: "Chapter 1", entries: ["Text."])),
        )
    }

    @Test(arguments: [
        ("inline", Entry.inline(.init(entries: ["a", "b"]))),
        ("inlineBlock", Entry.inlineBlock(.init(entries: ["a", "b"]))),
        ("inset", Entry.inset(.init(entries: ["a", "b"]))),
        ("insetReadaloud", Entry.insetReadaloud(.init(entries: ["a", "b"]))),
        ("variant", Entry.variant(.init(entries: ["a", "b"]))),
        ("variantInner", Entry.variantInner(.init(entries: ["a", "b"]))),
        ("variantSub", Entry.variantSub(.init(entries: ["a", "b"]))),
        ("actions", Entry.actions(.init(entries: ["a", "b"]))),
    ])
    func `Entries-like entry`(type: String, value: Entry) throws {
        try testCodable(
            json: """
            {
                "type": "\(type)",
                "entries": ["a", "b"]
            }
            """,
            value: value,
        )
    }

    @Test
    func `Flow block without entries`() throws {
        try testCodable(
            json: """
            {
                "type": "flowBlock",
                "name": "Start"
            }
            """,
            value: Entry.flowBlock(.init(name: "Start")),
        )
    }

    @Test
    func `Homebrew entry`() throws {
        try testCodable(
            json: """
            {
                "type": "homebrew",
                "entries": ["New text."],
                "movedTo": "Elsewhere.",
                "oldEntries": ["Old text."]
            }
            """,
            value: Entry.homebrew(.init(entries: ["New text."], movedTo: "Elsewhere.", oldEntries: ["Old text."])),
        )
    }

    @Test
    func `Quote entry`() throws {
        try testCodable(
            json: """
            {
                "type": "quote",
                "entries": ["I came, I saw."],
                "by": "Julius",
                "from": "Gallic Wars",
                "skipMarks": true,
                "skipItalics": false,
                "style": "quote-pull"
            }
            """,
            value: Entry.quote(.init(
                entries: ["I came, I saw."],
                by: ["Julius"],
                from: "Gallic Wars",
                skipMarks: true,
                skipItalics: false,
                style: "quote-pull",
            )),
        )
    }

    @Test
    func `Quote entry with multiple authors`() throws {
        try testCodable(
            json: """
            {
                "type": "quote",
                "entries": ["Hello."],
                "by": ["Alice", "Bob"]
            }
            """,
            value: Entry.quote(.init(entries: ["Hello."], by: ["Alice", "Bob"])),
        )
    }

    @Test
    func `Options entry`() throws {
        try testCodable(
            json: """
            {
                "type": "options",
                "count": 2,
                "style": "list-hang",
                "entries": ["One", "Two", "Three"]
            }
            """,
            value: Entry.options(.init(count: 2, style: .hang, entries: ["One", "Two", "Three"])),
        )
    }

    @Test
    func `Table entry`() throws {
        try testCodable(
            json: """
            {
                "type": "table",
                "caption": "Trinkets",
                "colLabels": [
                    "{@dice d4}",
                    {
                        "type": "cellHeader",
                        "entry": "Trinket",
                        "width": 2
                    }
                ],
                "colStyles": ["col-2 text-center", "col-10"],
                "rows": [
                    ["1", "A mummified goblin hand"],
                    {
                        "type": "row",
                        "style": "row-indent-first",
                        "row": ["2", "A piece of crystal"]
                    },
                    [
                        {
                            "type": "cell",
                            "roll": {
                                "min": 3,
                                "max": 4,
                                "pad": true
                            }
                        },
                        "A tiny doll"
                    ],
                    [
                        {
                            "type": "cell",
                            "roll": {
                                "exact": 5
                            }
                        },
                        {
                            "type": "cell",
                            "width": 2,
                            "entry": "A crystal ball"
                        }
                    ]
                ],
                "footnotes": ["{@note Roll again.}"],
                "isStriped": false,
                "name": "Trinkets"
            }
            """,
            value: Entry.table(.init(
                name: "Trinkets",
                caption: "Trinkets",
                isStriped: false,
                colLabels: [
                    .string("{@dice d4}"),
                    .header(.init(entry: "Trinket", width: 2)),
                ],
                colStyles: ["col-2 text-center", "col-10"],
                rows: [
                    .cells(["1", "A mummified goblin hand"]),
                    .row(.init(style: "row-indent-first", row: ["2", "A piece of crystal"])),
                    .cells([.tableCell(.init(roll: .range(min: 3, max: 4, pad: true))), "A tiny doll"]),
                    .cells([
                        .tableCell(.init(roll: .exact(5))),
                        .tableCell(.init(entry: "A crystal ball", width: 2)),
                    ]),
                ],
                footnotes: ["{@note Roll again.}"],
            )),
        )
    }

    @Test
    func `Table with label rows`() throws {
        try testCodable(
            json: """
            {
                "type": "table",
                "colLabelRows": [
                    [{"type": "cellHeader", "entry": "Group", "width": 2}],
                    ["A", "B"]
                ],
                "rowLabels": ["First"],
                "rowStyles": ["bold"],
                "rows": [["1", "2"]],
                "intro": ["Intro."],
                "outro": ["Outro."],
                "isNameGenerator": true,
                "style": "striped"
            }
            """,
            value: Entry.table(.init(
                intro: ["Intro."],
                outro: ["Outro."],
                isNameGenerator: true,
                style: "striped",
                colLabelRows: [
                    [.header(.init(entry: "Group", width: 2))],
                    [.string("A"), .string("B")],
                ],
                rowLabels: ["First"],
                rowStyles: ["bold"],
                rows: [.cells(["1", "2"])],
            )),
        )
    }

    @Test
    func `Table group entry`() throws {
        try testCodable(
            json: """
            {
                "type": "tableGroup",
                "name": "Encounters",
                "tables": [
                    {
                        "type": "table",
                        "rows": [["1", "Orc"]]
                    }
                ]
            }
            """,
            value: Entry.tableGroup(.init(
                name: "Encounters",
                tables: [.init(rows: [.cells(["1", "Orc"])])],
            )),
        )
    }

    @Test
    func `List entry`() throws {
        try testCodable(
            json: """
            {
                "type": "list",
                "style": "list-hang-notitle",
                "columns": 2,
                "start": 3,
                "items": [
                    "Plain item",
                    {
                        "type": "item",
                        "name": "Named",
                        "entry": "Item with entry."
                    },
                    {
                        "type": "item",
                        "name": "Multiple",
                        "entries": ["First.", "Second."],
                        "nameDot": false
                    },
                    {
                        "type": "itemSub",
                        "name": "Sub",
                        "entry": "Sub item."
                    },
                    {
                        "type": "itemSpell",
                        "name": "1st level (4 slots):",
                        "entry": "{@spell magic missile}"
                    }
                ]
            }
            """,
            value: Entry.list(.init(
                items: [
                    "Plain item",
                    .item(.init(name: "Named", entry: "Item with entry.")),
                    .item(.init(name: "Multiple", entries: ["First.", "Second."], nameDot: false)),
                    .itemSub(.init(name: "Sub", entry: "Sub item.")),
                    .itemSpell(.init(name: "1st level (4 slots):", entry: "{@spell magic missile}")),
                ],
                style: .hangNoTitle,
                columns: 2,
                start: 3,
            )),
        )
    }

    @Test
    func `Bonus entries`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "bonus",
                    "value": 2
                },
                {
                    "type": "bonusSpeed",
                    "value": -10
                }
            ]
            """,
            value: [Entry.bonus(.init(value: 2)), Entry.bonusSpeed(.init(value: -10))],
        )
    }

    @Test
    func `Dice entry`() throws {
        try testCodable(
            json: """
            {
                "type": "dice",
                "toRoll": [
                    {
                        "number": 2,
                        "faces": 6
                    },
                    {
                        "number": 1,
                        "faces": 4,
                        "modifier": 3,
                        "hideModifier": true
                    }
                ],
                "rollable": true
            }
            """,
            value: Entry.dice(.init(
                toRoll: [
                    .init(number: 2, faces: 6),
                    .init(number: 1, faces: 4, modifier: 3, hideModifier: true),
                ],
                rollable: true,
            )),
        )
    }

    @Test
    func `Ability entries`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "abilityDc",
                    "name": "Spell",
                    "attributes": ["int"]
                },
                {
                    "type": "abilityAttackMod",
                    "name": "Spell",
                    "attributes": ["spellcasting"]
                },
                {
                    "type": "abilityGeneric",
                    "name": "Ki",
                    "entry": "8 + your proficiency bonus + your Wisdom modifier",
                    "attributes": ["wis"]
                }
            ]
            """,
            value: [
                Entry.abilityDc(.init(name: "Spell", attributes: ["int"])),
                Entry.abilityAttackMod(.init(name: "Spell", attributes: ["spellcasting"])),
                Entry.abilityGeneric(.init(
                    name: "Ki",
                    entry: "8 + your proficiency bonus + your Wisdom modifier",
                    attributes: ["wis"],
                )),
            ],
        )
    }

    @Test
    func `Internal link entry`() throws {
        try testCodable(
            json: """
            {
                "type": "link",
                "entry": "Fireball",
                "href": {
                    "type": "internal",
                    "path": "spells.html",
                    "hash": "fireball_phb",
                    "hashPreEncoded": true,
                    "subhashes": [
                        {
                            "key": "filter",
                            "values": ["a", "b"]
                        },
                        {
                            "key": "page",
                            "values": ["2"],
                            "preEncoded": true
                        }
                    ],
                    "hover": {
                        "page": 241,
                        "source": "PHB"
                    }
                }
            }
            """,
            value: Entry.link(.init(
                entry: "Fireball",
                href: .internal(.init(
                    path: "spells.html",
                    hash: "fireball_phb",
                    hashPreEncoded: true,
                    subhashes: [
                        .init(key: "filter", values: ["a", "b"]),
                        .init(key: "page", values: ["2"], preEncoded: true),
                    ],
                    hover: .init(page: 241, source: "PHB"),
                )),
            )),
        )
    }

    @Test
    func `Internal link entry with single subhash value`() throws {
        try testCodable(
            json: """
            {
                "type": "link",
                "entry": "Fireball",
                "href": {
                    "type": "internal",
                    "path": "spells.html",
                    "subhashes": [
                        {
                            "key": "page",
                            "value": "2"
                        }
                    ]
                }
            }
            """,
            value: Entry.link(.init(
                entry: "Fireball",
                href: .internal(.init(
                    path: "spells.html",
                    subhashes: [
                        .init(key: "page", values: ["2"]),
                    ],
                )),
            )),
            encodedJson: """
            {
                "type": "link",
                "entry": "Fireball",
                "href": {
                    "type": "internal",
                    "path": "spells.html",
                    "subhashes": [
                        {
                            "key": "page",
                            "values": ["2"]
                        }
                    ]
                }
            }
            """,
        )
    }

    @Test
    func `External link entry`() throws {
        try testCodable(
            json: """
            {
                "type": "link",
                "entry": "D&D Beyond",
                "href": {
                    "type": "external",
                    "url": "https://www.dndbeyond.com/"
                }
            }
            """,
            value: Entry.link(.init(
                entry: "D&D Beyond",
                href: .external(#require(URL(string: "https://www.dndbeyond.com/"))),
            )),
        )
    }

    @Test
    func `Optional feature entry`() throws {
        try testCodable(
            json: """
            {
                "type": "optfeature",
                "name": "Agonizing Blast",
                "prerequisite": "{@spell eldritch blast} cantrip",
                "entries": ["Add your Charisma modifier."]
            }
            """,
            value: Entry.optFeature(.init(
                name: "Agonizing Blast",
                prerequisite: "{@spell eldritch blast} cantrip",
                entries: ["Add your Charisma modifier."],
            )),
        )
    }

    @Test
    func `Image entry`() throws {
        try testCodable(
            json: """
            {
                "type": "image",
                "href": {
                    "type": "internal",
                    "path": "adventure/LMoP/map.webp"
                },
                "hrefThumbnail": {
                    "type": "internal",
                    "path": "adventure/LMoP/thumbnail/map.webp"
                },
                "title": "Cragmaw Hideout",
                "credit": "Mike Schley",
                "altText": "A map of a cave.",
                "imageType": "map",
                "grid": {
                    "type": "square",
                    "size": 60,
                    "offsetX": 5,
                    "offsetY": -5,
                    "scale": 1.5,
                    "units": "feet",
                    "distance": 5
                },
                "mapRegions": [
                    {
                        "area": "001",
                        "points": [[0, 0], [10, 0], [10, 10]]
                    }
                ],
                "labelMapRegions": true,
                "mapParent": {
                    "id": "002",
                    "offsetX": 100,
                    "offsetY": 200,
                    "scaleX": 0.5,
                    "scaleY": 0.5,
                    "autoScale": false
                },
                "mapName": "Hideout",
                "width": 1200,
                "height": 800,
                "maxWidth": 600,
                "maxHeight": 400,
                "maxWidthUnits": "px",
                "maxHeightUnits": "px",
                "style": "deity-symbol",
                "expectsLightBackground": true,
                "expectsDarkBackground": true,
                "id": "003"
            }
            """,
            value: Entry.image(.init(
                id: "003",
                href: .path("adventure/LMoP/map.webp"),
                hrefThumbnail: .path("adventure/LMoP/thumbnail/map.webp"),
                title: "Cragmaw Hideout",
                credit: "Mike Schley",
                altText: "A map of a cave.",
                imageType: .map,
                grid: .init(
                    type: .square,
                    size: 60,
                    offsetX: 5,
                    offsetY: -5,
                    scale: 1.5,
                    units: "feet",
                    distance: 5,
                ),
                mapRegions: [.init(area: "001", points: [[0, 0], [10, 0], [10, 10]])],
                labelMapRegions: true,
                mapParent: .init(id: "002", offsetX: 100, offsetY: 200, scaleX: 0.5, scaleY: 0.5, autoScale: false),
                mapName: "Hideout",
                width: 1200,
                height: 800,
                maxWidth: 600,
                maxHeight: 400,
                maxWidthUnits: "px",
                maxHeightUnits: "px",
                style: "deity-symbol",
                expectsLightBackground: true,
                expectsDarkBackground: true,
            )),
        )
    }

    @Test
    func `Gallery entry`() throws {
        try testCodable(
            json: """
            {
                "type": "gallery",
                "images": [
                    {
                        "type": "image",
                        "href": {
                            "type": "external",
                            "url": "https://example.com/a.webp"
                        }
                    },
                    {
                        "type": "image",
                        "href": {
                            "type": "internal",
                            "path": "b.webp"
                        },
                        "title": "B"
                    }
                ]
            }
            """,
            value: Entry.gallery(.init(images: [
                .init(href: .url(#require(URL(string: "https://example.com/a.webp")))),
                .init(href: .path("b.webp"), title: "B"),
            ])),
        )
    }

    @Test
    func `Attack entry`() throws {
        try testCodable(
            json: """
            {
                "type": "attack",
                "name": "Scimitar",
                "attackType": "MW",
                "attackEntries": ["{@hit 4} to hit, reach 5 ft., one target."],
                "hitEntries": ["5 ({@damage 1d6 + 2}) slashing damage."]
            }
            """,
            value: Entry.attack(.init(
                name: "Scimitar",
                attackType: .melee,
                attackEntries: ["{@hit 4} to hit, reach 5 ft., one target."],
                hitEntries: ["5 ({@damage 1d6 + 2}) slashing damage."],
            )),
        )
    }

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

    @Test
    func `Inline statblock entry of other type`() throws {
        try testCodable(
            json: """
            {
                "type": "statblockInline",
                "statblockType": "item",
                "statblockData": {
                    "name": "Bag of Holding",
                    "source": "DMG"
                },
                "style": "inset"
            }
            """,
            value: Entry.statblockInline(.init(.other("item"), style: "inset")),
            encodedJson: """
            {
                "type": "statblockInline",
                "statblockType": "item",
                "style": "inset"
            }
            """,
        )
    }

    @Test
    func `Statblock entries`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "statblock",
                    "tag": "spell",
                    "name": "Fireball",
                    "source": "PHB",
                    "displayName": "Ball of Fire",
                    "hash": "fireball_phb",
                    "style": "inset",
                    "slotSize": "360",
                    "collapsed": true
                },
                {
                    "type": "statblock",
                    "tag": "deity",
                    "name": "Bane",
                    "pantheon": "Faerûnian"
                },
                {
                    "type": "statblock",
                    "tag": "itemProperty",
                    "abbreviation": "F"
                },
                {
                    "type": "statblock",
                    "prop": "subclass",
                    "name": "Champion",
                    "shortName": "Champion",
                    "source": "PHB",
                    "className": "Fighter",
                    "classSource": "PHB"
                }
            ]
            """,
            value: [
                Entry.statblock(.init(
                    name: "Fireball",
                    source: "PHB",
                    tag: "spell",
                    displayName: "Ball of Fire",
                    hash: "fireball_phb",
                    style: "inset",
                    slotSize: "360",
                    collapsed: true,
                )),
                Entry.statblock(.init(name: "Bane", tag: "deity", pantheon: "Faerûnian")),
                Entry.statblock(.init(tag: "itemProperty", abbreviation: "F")),
                Entry.statblock(.init(
                    name: "Champion",
                    source: "PHB",
                    prop: "subclass",
                    shortName: "Champion",
                    className: "Fighter",
                    classSource: "PHB",
                )),
            ],
        )
    }

    @Test
    func `Reference entries`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "refClassFeature",
                    "classFeature": "Rage|Barbarian||1"
                },
                {
                    "type": "refSubclassFeature",
                    "subclassFeature": "Frenzy|Barbarian||Berserker||3"
                },
                {
                    "type": "refOptionalfeature",
                    "optionalfeature": "Agonizing Blast",
                    "name": "Blast",
                    "preserve": {
                        "prerequisite": true,
                        "consumes": true
                    }
                },
                {
                    "type": "refFeat",
                    "feat": "Alert|XPHB",
                    "name": "Alert"
                }
            ]
            """,
            value: [
                Entry.refClassFeature(.init("Rage|Barbarian||1")),
                Entry.refSubclassFeature(.init("Frenzy|Barbarian||Berserker||3")),
                Entry.refOptionalFeature(.init(
                    "Agonizing Blast",
                    name: "Blast",
                    preserve: .init(prerequisite: true, consumes: true),
                )),
                Entry.refFeat(.init("Alert|XPHB", name: "Alert")),
            ],
        )
    }

    @Test
    func `Horizontal rule entry`() throws {
        try testCodable(
            json: """
            {
                "type": "hr"
            }
            """,
            value: Entry.hr,
        )
    }

    @Test
    func `Flowchart entry`() throws {
        try testCodable(
            json: """
            {
                "type": "flowchart",
                "blocks": [
                    {
                        "type": "flowBlock",
                        "name": "Step 1",
                        "entries": ["Begin."]
                    }
                ]
            }
            """,
            value: Entry.flowchart(.init(blocks: [.flowBlock(.init(name: "Step 1", entries: ["Begin."]))])),
        )
    }

    @Test
    func `Ingredient entry`() throws {
        try testCodable(
            json: """
            {
                "type": "ingredient",
                "entry": "{=amount1} cups flour, {=amount2} eggs",
                "amount1": 1.5,
                "amount2": 2
            }
            """,
            value: Entry.ingredient(.init(
                entry: "{=amount1} cups flour, {=amount2} eggs",
                amounts: [1: 1.5, 2: 2],
            )),
        )
    }

    @Test
    func `Ingredient with malformed amount`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "ingredient",
                "entry": "{=amountOne} cups flour",
                "amountOne": 1.5
            }
            """.utf8))
        }
    }

    @Test
    func `Wrapper entries`() throws {
        try testCodable(
            json: """
            [
                {
                    "type": "wrapper",
                    "wrapped": "Text.",
                    "source": "PHB"
                },
                {
                    "type": "wrapper",
                    "wrappeds": ["One.", "Two."]
                }
            ]
            """,
            value: [
                Entry.wrapper(.init(source: "PHB", wrapped: "Text.")),
                Entry.wrapper(.init(wrappeds: ["One.", "Two."])),
            ],
        )
    }

    @Test
    func `Table row entry`() throws {
        try testCodable(
            json: """
            {
                "type": "row",
                "style": "row-indent-first",
                "row": ["1", 2]
            }
            """,
            value: Entry.tableRow(.init(style: "row-indent-first", row: ["1", 2])),
        )
    }

    @Test
    func `Spellcasting entry`() throws {
        try testCodable(
            json: """
            {
                "type": "spellcasting",
                "name": "Spellcasting",
                "will": [
                    "{@spell Mage Hand|XPHB}"
                ]
            }
            """,
            value: Entry.spellcasting(Spellcasting(
                "Spellcasting",
                spells: [.will: [.always: ["{@spell Mage Hand|XPHB}"]]],
            )),
        )
    }

    @Test
    func `Encoded entry includes type`() throws {
        let entry = Entry.list(.init(items: [.item(.init(name: "Named", entry: "Text."))]))
        let encoded = try JSONSerialization.jsonObject(with: JSONEncoder().encode(entry)) as? NSDictionary
        let expected: [String: Any] = [
            "type": "list",
            "items": [
                [
                    "type": "item",
                    "name": "Named",
                    "entry": "Text.",
                ],
            ],
        ]
        #expect(encoded == expected as NSDictionary)
    }

    @Test
    func `Equal entries hash equally`() {
        let entry = Entry.entries(.init(name: "Name", entries: ["Text.", .list(.init(items: [1, 2]))]))
        let same = Entry.entries(.init(name: "Name", entries: ["Text.", .list(.init(items: [1, 2]))]))
        let different = Entry.section(.init(name: "Name", entries: ["Text.", .list(.init(items: [1, 2]))]))

        #expect(entry.hashValue == same.hashValue)
        #expect(Set([entry, same, different]).count == 2)
    }

    @Test(arguments: [
        "section",
        "entries",
        "inline",
        "inlineBlock",
        "inset",
        "insetReadaloud",
        "variant",
        "variantInner",
        "variantSub",
        "actions",
        "quote",
        "options",
    ])
    func `Missing entries`(type: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "\(type)",
                "name": "Name"
            }
            """.utf8))
        }
    }

    @Test(arguments: [
        "table",
        "tableGroup",
        "row",
        "list",
        "bonus",
        "bonusSpeed",
        "abilityDc",
        "abilityAttackMod",
        "abilityGeneric",
        "link",
        "itemSpell",
        "image",
        "gallery",
        "attack",
        "statblockInline",
        "refClassFeature",
        "refSubclassFeature",
        "refOptionalfeature",
        "refFeat",
        "flowchart",
        "ingredient",
    ])
    func `Missing required property`(type: String) {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "\(type)",
                "name": "Name"
            }
            """.utf8))
        }
    }

    @Test
    func `Missing type`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "name": "Name",
                "entries": []
            }
            """.utf8))
        }
    }

    @Test
    func `Unknown entry type`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Entry.self, from: Data("""
            {
                "type": "dataSpell",
                "name": "Animate Magic"
            }
            """.utf8))
        }
    }

    @Test
    func `Type of entry`() {
        #expect(Entry.string("Text.").type == nil)
        #expect(Entry.integer(1).type == nil)
        #expect(Entry.hr.type == .hr)
        #expect(Entry.tableRow(.init(row: [])).type == .tableRow)
    }
}

struct EntryListStyleTests {
    static let expectedValues: [(Entry.List.Style, String)] = [
        (.caption, "list-caption"),
        (.decimal, "list-decimal"),
        (.hang, "list-hang"),
        (.hangNoTitle, "list-hang-notitle"),
        (.hangSubtrait, "list-hang-subtrait"),
        (.lowerRoman, "list-lower-roman"),
        (.name, "list-name"),
        (.noBullets, "list-no-bullets"),
        (.upperRoman, "list-upper-roman"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(style: Entry.List.Style, rawValue: String) {
        #expect(style.rawValue == rawValue)
        #expect(Entry.List.Style(rawValue: rawValue) == style)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Entry.List.Style.allCases.count == Self.expectedValues.count)
    }

    @Test(arguments: Entry.List.Style.allCases)
    func `Encoded as raw value`(style: Entry.List.Style) throws {
        try testCodable(
            json: """
            "\(style.rawValue)"
            """,
            value: style,
        )
    }

    @Test
    func `Unknown style keeps its raw value`() throws {
        try testCodable(
            json: """
            "list-SpideySense"
            """,
            value: Entry.List.Style(rawValue: "list-SpideySense"),
        )
    }
}

struct EntryTypeTests {
    static let expectedValues: [(Entry.EntryType, String)] = [
        (.section, "section"),
        (.entries, "entries"),
        (.homebrew, "homebrew"),
        (.quote, "quote"),
        (.inline, "inline"),
        (.inlineBlock, "inlineBlock"),
        (.options, "options"),
        (.tableGroup, "tableGroup"),
        (.table, "table"),
        (.tableRow, "row"),
        (.tableCell, "cell"),
        (.list, "list"),
        (.bonus, "bonus"),
        (.bonusSpeed, "bonusSpeed"),
        (.dice, "dice"),
        (.abilityDc, "abilityDc"),
        (.abilityAttackMod, "abilityAttackMod"),
        (.abilityGeneric, "abilityGeneric"),
        (.link, "link"),
        (.optFeature, "optfeature"),
        (.inset, "inset"),
        (.insetReadaloud, "insetReadaloud"),
        (.variant, "variant"),
        (.variantInner, "variantInner"),
        (.variantSub, "variantSub"),
        (.item, "item"),
        (.itemSub, "itemSub"),
        (.itemSpell, "itemSpell"),
        (.image, "image"),
        (.gallery, "gallery"),
        (.actions, "actions"),
        (.attack, "attack"),
        (.statblockInline, "statblockInline"),
        (.statblock, "statblock"),
        (.refClassFeature, "refClassFeature"),
        (.refSubclassFeature, "refSubclassFeature"),
        (.refOptionalFeature, "refOptionalfeature"),
        (.refFeat, "refFeat"),
        (.hr, "hr"),
        (.spellcasting, "spellcasting"),
        (.flowchart, "flowchart"),
        (.flowBlock, "flowBlock"),
        (.ingredient, "ingredient"),
        (.wrapper, "wrapper"),
    ]

    @Test(arguments: expectedValues)
    func `Raw value`(type: Entry.EntryType, rawValue: String) {
        #expect(type.rawValue == rawValue)
        #expect(Entry.EntryType(rawValue: rawValue) == type)
    }

    @Test
    func `All cases have expected values`() {
        #expect(Entry.EntryType.allCases.count == Self.expectedValues.count)
    }

    @Test(arguments: Entry.EntryType.allCases)
    func `Encoded as raw value`(type: Entry.EntryType) throws {
        try testCodable(
            json: """
            "\(type.rawValue)"
            """,
            value: type,
        )
    }
}
