//
//  Tag+CodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/25.
//

import Testing
@testable import FifthEdition

struct ActionTagCodableTests {
    @Test(arguments: ActionTag.allCases)
    func `Action tags`(_ actionTag: ActionTag) throws {
        try testCodable(
            json: """
            "\(actionTag.rawValue)"
            """,
            value: actionTag,
        )
    }
}

struct DamageTagCodableTests {
    @Test(arguments: Damage.tags)
    func `Tagged damage types`(damage: Damage, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: damage,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged damage type set`() throws {
        try testCodable(
            json: """
            [
                "B",
                "S"
            ]
            """,
            value: Set<Damage>([
                .bludgeoning,
                .slashing,
            ]),
            configuration: .tag,
        )
    }
}

struct LanguageTagCodableTests {
    @Test(arguments: LanguageTag.allCases)
    func `Language tag`(_ languageTag: LanguageTag) throws {
        try testCodable(
            json: """
            "\(languageTag.rawValue)"
            """,
            value: languageTag,
        )
    }

    @Test(arguments: LanguageTag.tags)
    func `Tagged language tags`(languageTag: LanguageTag, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: languageTag,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged language tags set`() throws {
        try testCodable(
            json: """
            [
                "LF",
                "TP"
            ]
            """,
            value: Set<LanguageTag>([
                .languagesKnownInLife,
                .telepathy,
            ]),
            configuration: .tag,
        )
    }
}

struct MiscTagCodableTests {
    @Test(arguments: MiscTag.allCases)
    func `Misc tag`(_ miscTag: MiscTag) throws {
        try testCodable(
            json: """
            "\(miscTag.rawValue)"
            """,
            value: miscTag,
        )
    }

    @Test(arguments: MiscTag.tags)
    func `Tagged misc tags`(miscTag: MiscTag, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: miscTag,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged misc tags set`() throws {
        try testCodable(
            json: """
            [
                "AOE",
                "CUR"
            ]
            """,
            value: Set<MiscTag>([
                .hasAreasOfEffect,
                .inflictsCurse,
            ]),
            configuration: .tag,
        )
    }

    @Test
    func `Melee and ranged attack tags`() throws {
        try testCodable(
            json: """
            "MA"
            """,
            value: MiscTag.hasMeleeAttacks,
            configuration: .tag,
        )
        try testCodable(
            json: """
            "RA"
            """,
            value: MiscTag.hasRangedAttacks,
            configuration: .tag,
        )
    }
}

struct SpellcastingTagCodableTests {
    @Test(arguments: SpellcastingTag.allCases)
    func `Spellcasting tags`(_ spellcastingTag: SpellcastingTag) throws {
        try testCodable(
            json: """
            "\(spellcastingTag.rawValue)"
            """,
            value: spellcastingTag,
        )
    }

    @Test(arguments: SpellcastingTag.tags)
    func `Tagged spellcasting tags`(spellcastingTag: SpellcastingTag, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: spellcastingTag,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged spellcasting tags set`() throws {
        try testCodable(
            json: """
            [
                "P",
                "I",
            ]
            """,
            value: Set<SpellcastingTag>([
                .innate,
                .psionics,
            ]),
            configuration: .tag,
        )
    }
}

struct TraitTagCodableTests {
    @Test(arguments: TraitTag.allCases)
    func `Trait tags`(_ traitTag: TraitTag) throws {
        try testCodable(
            json: """
            "\(traitTag.rawValue)"
            """,
            value: traitTag,
        )
    }
}
