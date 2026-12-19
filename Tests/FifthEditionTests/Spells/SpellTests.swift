//
//  SpellTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellCodableTests {
    @Test
    func `Minimal spell`() throws {
        try testCodable(
            json: """
            {
                "name": "Acid Splash",
                "source": "XPHB",
                "level": 0,
                "school": "V",
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "point",
                    "distance": {
                        "type": "feet",
                        "amount": 60
                    }
                },
                "duration": [
                    {
                        "type": "instant"
                    }
                ],
                "entries": []
            }
            """,
            value: Spell(
                name: "Acid Splash",
                source: "XPHB",
                level: 0,
                school: .evocation,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.point, distance: .feet(60)),
                duration: [EffectDuration(.instant)],
                entries: [],
            ),
        )
    }

    @Test
    func `Typical spell`() throws {
        try testCodable(
            json: """
            {
                "name": "Acid Splash",
                "source": "XPHB",
                "page": 239,
                "srd52": true,
                "basicRules2024": true,
                "level": 0,
                "school": "V",
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "point",
                    "distance": {
                        "type": "feet",
                        "amount": 60
                    }
                },
                "components": {
                    "v": true,
                    "s": true
                },
                "duration": [
                    {
                        "type": "instant"
                    }
                ],
                "entries": [
                    "You create an acidic bubble at a point within range."
                ],
                "entriesHigherLevel": [
                    {
                        "type": "entries",
                        "name": "Cantrip Upgrade",
                        "entries": [
                            "The damage increases by {@damage 1d6} when you reach level 5."
                        ]
                    }
                ],
                "scalingLevelDice": {
                    "label": "Acid damage",
                    "scaling": {
                        "1": "1d6",
                        "5": "2d6",
                        "11": "3d6",
                        "17": "4d6"
                    }
                },
                "damageInflict": [
                    "acid"
                ],
                "savingThrow": [
                    "dexterity"
                ],
                "miscTags": [
                    "SCL"
                ],
                "areaTags": [
                    "MT"
                ]
            }
            """,
            value: Spell(
                name: "Acid Splash",
                source: "XPHB",
                page: 239,
                srd52: .present,
                basicRules2024: .present,
                level: 0,
                school: .evocation,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.point, distance: .feet(60)),
                components: [.verbal, .somatic],
                duration: [EffectDuration(.instant)],
                entries: ["You create an acidic bubble at a point within range."],
                entriesHigherLevel: [
                    .entries(.init(
                        name: "Cantrip Upgrade",
                        entries: ["The damage increases by {@damage 1d6} when you reach level 5."],
                    )),
                ],
                damageInflict: [.acid],
                savingThrow: [.dexterity],
                areaTags: [.multipleTargets],
                miscTags: [.scalingEffects],
                leveledDice: [
                    .init(label: "Acid damage", scaling: [
                        1: .dice(.d6),
                        5: .dice(.d6, count: 2),
                        11: .dice(.d6, count: 3),
                        17: .dice(.d6, count: 4),
                    ]),
                ],
            ),
        )
    }

    @Test
    func `Ritual concentration spell`() throws {
        try testCodable(
            json: """
            {
                "name": "Detect Magic",
                "source": "XPHB",
                "level": 1,
                "school": "D",
                "meta": {
                    "ritual": true
                },
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "emanation",
                    "distance": {
                        "type": "feet",
                        "amount": 30
                    }
                },
                "components": {
                    "v": true,
                    "s": true,
                    "m": "a bit of fleece",
                    "r": true
                },
                "duration": [
                    {
                        "type": "timed",
                        "duration": {
                            "type": "minute",
                            "amount": 10,
                            "upTo": true
                        },
                        "concentration": true
                    }
                ],
                "entries": []
            }
            """,
            value: Spell(
                name: "Detect Magic",
                source: "XPHB",
                level: 1,
                school: .divination,
                canBeRitual: true,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.emanation, distance: .feet(30)),
                components: [.verbal, .somatic, .material("a bit of fleece"), .royalty],
                duration: [
                    EffectDuration(.timed(0...10, .minute), isConcentration: true),
                ],
                entries: [],
            ),
        )
    }

    @Test
    func `Multiple scaling level dice`() throws {
        try testCodable(
            json: """
            {
                "name": "Toll the Dead",
                "source": "XPHB",
                "level": 0,
                "school": "N",
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "point",
                    "distance": {
                        "type": "feet",
                        "amount": 60
                    }
                },
                "duration": [
                    {
                        "type": "instant"
                    }
                ],
                "entries": [],
                "scalingLevelDice": [
                    {
                        "label": "Necrotic damage",
                        "scaling": {
                            "1": "1d8",
                            "5": "2d8"
                        }
                    },
                    {
                        "label": "Necrotic damage (damaged target)",
                        "scaling": {
                            "1": "1d12",
                            "5": "2d12"
                        }
                    }
                ]
            }
            """,
            value: Spell(
                name: "Toll the Dead",
                source: "XPHB",
                level: 0,
                school: .necromancy,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.point, distance: .feet(60)),
                duration: [EffectDuration(.instant)],
                entries: [],
                leveledDice: [
                    .init(label: "Necrotic damage", scaling: [1: .dice(.d8), 5: .dice(.d8, count: 2)]),
                    .init(
                        label: "Necrotic damage (damaged target)",
                        scaling: [1: .dice(.d12), 5: .dice(.d12, count: 2)],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Scaling level dice with spellcasting modifier`() throws {
        try testCodable(
            json: """
            {
                "name": "Green-Flame Blade",
                "source": "TCE",
                "level": 0,
                "school": "V",
                "time": [
                    {
                        "number": 1,
                        "unit": "action"
                    }
                ],
                "range": {
                    "type": "point",
                    "distance": {
                        "type": "self"
                    }
                },
                "duration": [
                    {
                        "type": "instant"
                    }
                ],
                "entries": [],
                "scalingLevelDice": {
                    "label": "Fire damage to secondary creature",
                    "scaling": {
                        "1": "{{spellcasting_mod}}",
                        "5": "1d8 + {{spellcasting_mod}}"
                    }
                }
            }
            """,
            value: Spell(
                name: "Green-Flame Blade",
                source: "TCE",
                level: 0,
                school: .evocation,
                castingTime: [ActivationTime(.action, number: 1)],
                range: EffectRange(.point, distance: .caster),
                duration: [EffectDuration(.instant)],
                entries: [],
                leveledDice: [
                    .init(label: "Fire damage to secondary creature", scaling: [
                        1: .variable(.spellcastingModifier),
                        5: .dice(.d8) + .variable(.spellcastingModifier),
                    ]),
                ],
            ),
        )
    }

    @Test
    func `Tags`() throws {
        try testCodable(
            json: """
            {
                "name": "Example",
                "source": "XPHB",
                "level": 3,
                "school": "A",
                "subschools": [
                    "contaminated"
                ],
                "time": [
                    {
                        "number": 1,
                        "unit": "minute"
                    }
                ],
                "range": {
                    "type": "special"
                },
                "duration": [
                    {
                        "type": "special"
                    }
                ],
                "entries": [],
                "damageResist": [
                    "fire"
                ],
                "damageImmune": [
                    "cold"
                ],
                "damageVulnerable": [
                    "thunder"
                ],
                "conditionInflict": [
                    "charmed"
                ],
                "conditionImmune": [
                    "frightened"
                ],
                "abilityCheck": [
                    "strength"
                ],
                "spellAttack": [
                    "M",
                    "R"
                ],
                "affectsCreatureType": [
                    "undead"
                ],
                "legacy": true,
                "hasFluff": true,
                "hasFluffImages": true,
                "alias": [
                    "Other Name"
                ],
                "referenceSources": [
                    "PHB"
                ],
                "reprintedAs": [
                    "Example|XPHB"
                ]
            }
            """,
            value: Spell(
                name: "Example",
                alias: ["Other Name"],
                source: "XPHB",
                isLegacy: true,
                referenceSources: ["PHB"],
                reprintedAs: ["Example|XPHB"],
                level: 3,
                school: .abjuration,
                subschools: [.contaminated],
                castingTime: [ActivationTime(.minute, number: 1)],
                range: EffectRange(.special),
                duration: [EffectDuration(.special)],
                entries: [],
                damageResist: [.fire],
                damageImmune: [.cold],
                damageVulnerable: [.thunder],
                conditionInflict: [.charmed],
                conditionImmune: [.frightened],
                abilityCheck: [.strength],
                spellAttack: [.melee, .ranged],
                affectsCreatureType: [.undead],
                hasFluff: true,
                hasFluffImages: true,
            ),
        )
    }
}

struct SpellFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    /// Returns a spell with the given level and school of magic.
    ///
    /// - Parameters:
    ///   - level: Spell level, with `0` for cantrips.
    ///   - school: School of magic.
    ///   - subschools: Further categories within `school`.
    ///   - canBeRitual: Whether the spell can be cast as a ritual.
    ///   - isTechnomagic: Whether the spell is technomagic.
    /// - Returns: Spell to format.
    static func spell(level: Int,
                      school: SpellSchool,
                      subschools: Set<SpellSchool.Subschool> = [],
                      canBeRitual: Bool = false,
                      isTechnomagic: Bool = false) -> Spell
    {
        Spell(
            name: "Test",
            source: "XPHB",
            level: level,
            school: school,
            subschools: subschools,
            canBeRitual: canBeRitual,
            isTechnomagic: isTechnomagic,
            castingTime: [ActivationTime(.action, number: 1)],
            range: EffectRange(.point, distance: .feet(60)),
            duration: [EffectDuration(.instant)],
            entries: [],
        )
    }

    @Test(arguments: [
        (1, "Level 1 Evocation"),
        (2, "Level 2 Evocation"),
        (3, "Level 3 Evocation"),
        (9, "Level 9 Evocation"),
    ])
    func `spell() formats cardinal level and capitalized school`(level: Int, expected: String) throws {
        let spell = Self.spell(level: level, school: .evocation)
        let formatter = Spell.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(spell)
        #expect(String(attributed.characters) == formatted)

        let levelRange = try #require(attributed.range(of: "Level \(level)"))
        #expect(attributed[levelRange].spellLevel == level)

        let schoolRange = try #require(attributed.range(of: "Evocation"))
        #expect(attributed[schoolRange].spellSchool == .evocation)
    }

    @Test(arguments: [
        (1, "1st-Level Evocation"),
        (2, "2nd-Level Evocation"),
        (3, "3rd-Level Evocation"),
        (9, "9th-Level Evocation"),
    ])
    func `spell(number:) formats ordinal level`(level: Int, expected: String) {
        let spell = Self.spell(level: level, school: .evocation)
        let formatter = Spell.FormatStyle(number: .ordinal).locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(spell)
        #expect(String(attributed.characters) == formatted)
    }

    @Test(arguments: [
        (1, "1st-level evocation"),
        (2, "2nd-level evocation"),
        (3, "3rd-level evocation"),
        (9, "9th-level evocation"),
    ])
    func `spell(case:number:) formats lowercased ordinal level and school`(level: Int, expected: String) throws {
        let spell = Self.spell(level: level, school: .evocation)
        let formatter = Spell.FormatStyle(case: .lowercased, number: .ordinal).locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(spell)
        #expect(String(attributed.characters) == formatted)

        let schoolRange = try #require(attributed.range(of: "evocation"))
        #expect(attributed[schoolRange].spellSchool == .evocation)
    }

    @Test
    func `spell(case:) capitalizes the first word of a lowercased cardinal level`() {
        let spell = Self.spell(level: 3, school: .evocation)
        let formatter = Spell.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == "Level 3 evocation")
    }

    @Test(arguments: [
        (Spell.FormatStyle.Number.cardinal, "Evocation Cantrip"),
        (Spell.FormatStyle.Number.ordinal, "Evocation Cantrip"),
    ])
    func `spell() formats cantrip after school`(number: Spell.FormatStyle.Number, expected: String) throws {
        let spell = Self.spell(level: 0, school: .evocation)
        let formatter = Spell.FormatStyle(number: number).locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(spell)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.spellLevel == 0)

        let schoolRange = try #require(attributed.range(of: "Evocation"))
        #expect(attributed[schoolRange].spellSchool == .evocation)
    }

    @Test
    func `spell(case:) formats lowercased cantrip after capitalized school`() {
        let spell = Self.spell(level: 0, school: .evocation)
        let formatter = Spell.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == "Evocation cantrip")
    }

    @Test
    func `spell() omits ritual`() {
        let spell = Self.spell(level: 1, school: .abjuration, canBeRitual: true)
        let formatter = Spell.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == "Level 1 Abjuration")
    }

    @Test(arguments: [
        (Spell.FormatStyle.Case.capitalized, "1st-Level Abjuration (Ritual)"),
        (Spell.FormatStyle.Case.lowercased, "1st-level abjuration (ritual)"),
    ])
    func `spell(ritual:) formats ritual tag`(case: Spell.FormatStyle.Case, expected: String) {
        let spell = Self.spell(level: 1, school: .abjuration, canBeRitual: true)
        let formatter = Spell.FormatStyle(case: `case`, number: .ordinal, ritual: .shown).locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == expected)

        let attributed = formatter.attributed.format(spell)
        #expect(String(attributed.characters) == formatted)
    }

    @Test
    func `spell(ritual:) omits ritual tag when spell can't be a ritual`() {
        let spell = Self.spell(level: 1, school: .abjuration)
        let formatter = Spell.FormatStyle(ritual: .shown).locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == "Level 1 Abjuration")
    }

    @Test(arguments: [
        (Spell.FormatStyle.Case.capitalized, "Level 2 Transmutation (Contaminated, Ritual, Technomagic)"),
        (Spell.FormatStyle.Case.lowercased, "Level 2 transmutation (contaminated, ritual, technomagic)"),
    ])
    func `spell(ritual:) formats subschools and tags`(case: Spell.FormatStyle.Case, expected: String) {
        let spell = Self.spell(
            level: 2,
            school: .transmutation,
            subschools: [.contaminated],
            canBeRitual: true,
            isTechnomagic: true,
        )
        let formatter = Spell.FormatStyle(case: `case`, ritual: .shown).locale(Self.locale)
        let formatted = formatter.format(spell)
        #expect(formatted == expected)
    }

    @Test
    func `spell(case:number:ritual:) returns format style`() {
        let spell = Self.spell(level: 1, school: .abjuration, canBeRitual: true)
        #expect(spell.formatted(.spell().locale(Self.locale)) == "Level 1 Abjuration")
        #expect(
            spell.formatted(.spell(case: .lowercased, number: .ordinal, ritual: .shown).locale(Self.locale))
                == "1st-level abjuration (ritual)",
        )
    }
}
