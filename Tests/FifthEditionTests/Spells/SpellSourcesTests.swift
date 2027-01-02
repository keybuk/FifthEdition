//
//  SpellSourcesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Testing
@testable import FifthEdition

struct SpellSourcesCodableTests {
    @Test
    func `Spell sources`() throws {
        try testCodable(
            json: """
            {
                "PHB": {
                    "Fireball": {
                        "class": [
                            {
                                "name": "Sorcerer",
                                "source": "PHB"
                            },
                            {
                                "name": "Wizard",
                                "source": "PHB"
                            }
                        ],
                        "classVariant": [
                            {
                                "name": "Artificer",
                                "source": "TCE",
                                "definedInSource": "TCE"
                            }
                        ]
                    }
                },
                "XPHB": {
                    "Fireball": {
                        "class": [
                            {
                                "name": "Wizard",
                                "source": "XPHB"
                            }
                        ]
                    }
                }
            }
            """,
            value: SpellSources([
                "Fireball|PHB": .init(
                    classes: [.init(name: "Sorcerer", source: "PHB"), .init(name: "Wizard", source: "PHB")],
                    classVariants: [.init(name: "Artificer", source: "TCE", addedIn: "TCE")],
                ),
                "Fireball|XPHB": .init(classes: [.init(name: "Wizard", source: "XPHB")]),
            ]),
        )
    }

    @Test
    func `Spell sources with everything that homebrew gives`() throws {
        try testCodable(
            json: """
            {
                "HB": {
                    "Codball": {
                        "_subclasses": [
                            {
                                "class": {
                                    "name": "Wizard",
                                    "source": "PHB"
                                },
                                "subclass": {
                                    "name": "School of Codfishing",
                                    "shortName": "Codfishing",
                                    "source": "HB"
                                }
                            }
                        ],
                        "_species": [
                            {
                                "name": "Codfolk",
                                "source": "HB"
                            }
                        ],
                        "_backgrounds": [
                            "Fisher|HB"
                        ],
                        "_feats": [
                            "Cod Initiate|HB"
                        ],
                        "_optionalFeatures": [
                            {
                                "name": "Pact of the Net",
                                "source": "HB"
                            }
                        ],
                        "_groups": [
                            "Fish|HB"
                        ]
                    }
                }
            }
            """,
            value: SpellSources([
                "Codball|HB": .init(
                    subclasses: [
                        .init(
                            name: "School of Codfishing",
                            shortName: "Codfishing",
                            characterClass: .init(name: "Wizard", source: "PHB"),
                            source: "HB",
                        ),
                    ],
                    species: [.init(name: "Codfolk", source: "HB")],
                    backgrounds: ["Fisher|HB"],
                    feats: ["Cod Initiate|HB"],
                    optionalFeatures: [.init(name: "Pact of the Net", source: "HB")],
                    groups: ["Fish|HB"],
                ),
            ]),
        )
    }
}

struct SpellSourcesSpellClassComparableTests {
    static let ordered: [SpellSources.SpellClass] = [
        .init(name: "Artificer", source: "TCE"),
        .init(name: "Artificer", source: "TCE", addedIn: "TCE"),
        .init(name: "Sorcerer", source: "PHB"),
        .init(name: "Wizard", source: "PHB"),
        .init(name: "Wizard", source: "XPHB"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: SpellSources.SpellClass) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: SpellSources.SpellClass),
        rhs: (offset: Int, element: SpellSources.SpellClass),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: SpellSources.SpellClass) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }
}

struct SpellSourcesTests {
    @Test
    func `Spell sources from dictionary literal`() {
        let sources: SpellSources = [
            "Fireball|XPHB": .init(classes: [.init(name: "Wizard", source: "XPHB")]),
        ]
        #expect(sources.spells == ["Fireball|XPHB": .init(classes: [.init(name: "Wizard", source: "XPHB")])])
    }

    @Test
    func `Spell class has a UID`() {
        let reference = SpellSources.SpellClass(name: "Wizard", source: "XPHB")
        #expect(reference.uid == "wizard|xphb")
    }

    @Test
    func `Spell subclass, species, and optional feature have identifiers`() {
        let subclass = SpellSources.SpellSubclass(
            name: "Circle of the Land",
            shortName: "Land",
            characterClass: .init(name: "Druid", source: "PHB"),
            source: "PHB",
        )
        #expect(subclass.identifier == "Land|Druid")
        #expect(SpellSources.SpellSpecies(name: "Goblin", source: "VGM").uid == "goblin|vgm")
        #expect(SpellSources.SpellOptionalFeature(name: "Pact of the Tome", source: "PHB")
            .uid == "pact of the tome|phb")
    }
}
