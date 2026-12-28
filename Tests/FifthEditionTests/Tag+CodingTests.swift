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
    func `Action tags`(actionTag: ActionTag) throws {
        try testCodable(
            json: """
            "\(actionTag.rawValue)"
            """,
            value: actionTag,
        )
    }
}

struct AreaTagCodableTests {
    @Test(arguments: AreaTag.tags)
    func `Tagged area tags`(areaTag: AreaTag, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: areaTag,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged area tags set`() throws {
        try testCodable(
            json: """
            [
                "ST",
                "C"
            ]
            """,
            value: Set<AreaTag>([
                .singleTarget,
                .cube,
            ]),
            configuration: .tag,
        )
    }
}

struct CharacterOptionOptionTypeCodableTests {
    @Test(arguments: CharacterOption.OptionType.tags)
    func `Tagged values`(value: CharacterOption.OptionType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: value,
            configuration: .tag,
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

struct EffectDurationUnitTagCodableTests {
    @Test(arguments: EffectDuration.Unit.tags)
    func `Tagged units`(unit: EffectDuration.Unit, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: unit,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a unit`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: EffectDuration.Unit(rawValue: "SpideySense"),
            configuration: .tag,
        )
    }
}

struct FeatCategoryCodableTests {
    @Test(arguments: FeatCategory.tags)
    func `Tagged feat categories`(featCategory: FeatCategory, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: featCategory,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged feat categories set`() throws {
        try testCodable(
            json: """
            [
                "FS",
                "O"
            ]
            """,
            value: Set<FeatCategory>([
                .fightingStyle,
                .origin,
            ]),
            configuration: .tag,
        )
    }
}

struct HazardTypeCodableTests {
    @Test(arguments: HazardType.tags)
    func `Tagged values`(value: HazardType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: value,
            configuration: .tag,
        )
    }
}

struct ItemTraitCodableTests {
    @Test(arguments: Item.Trait.tags)
    func `Tagged values`(value: Item.Trait, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: value,
            configuration: .tag,
        )
    }
}

struct ItemPropertyCodableTests {
    @Test(arguments: ItemProperty.tags)
    func `Tagged item properties`(itemProperty: ItemProperty, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: itemProperty,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a property of an item`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: ItemProperty(rawValue: "SpideySense"),
            configuration: .tag,
        )
    }
}

struct ItemTypeCodableTests {
    @Test(arguments: ItemType.tags)
    func `Tagged item types`(itemType: ItemType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: itemType,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a type of item`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: ItemType(rawValue: "SpideySense"),
            configuration: .tag,
        )
    }
}

struct LanguageTagCodableTests {
    @Test(arguments: LanguageTag.allCases)
    func `Language tag`(languageTag: LanguageTag) throws {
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
    func `Misc tag`(miscTag: MiscTag) throws {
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

struct ObjectTypeCodableTests {
    @Test(arguments: ObjectType.tags)
    func `Tagged values`(value: ObjectType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: value,
            configuration: .tag,
        )
    }
}

struct OptionalFeatureTypeCodableTests {
    @Test(arguments: OptionalFeatureType.tags)
    func `Tagged optional feature types`(optionalFeatureType: OptionalFeatureType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: optionalFeatureType,
            configuration: .tag,
        )
    }
}

struct PsionicTypeCodableTests {
    @Test(arguments: Psionic.PsionicType.tags)
    func `Tagged psionic types`(psionicType: Psionic.PsionicType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: psionicType,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a type of psionic`() throws {
        try testCodable(
            json: """
            "SpideySense"
            """,
            value: Psionic.PsionicType(rawValue: "SpideySense"),
            configuration: .tag,
        )
    }
}

struct RecipeDietCodableTests {
    @Test(arguments: Recipe.Diet.tags)
    func `Tagged diets`(diet: Recipe.Diet, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: diet,
            configuration: .tag,
        )
    }
}

struct SpellAttackCodableTests {
    @Test(arguments: SpellAttack.tags)
    func `Tagged spell attacks`(spellAttack: SpellAttack, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: spellAttack,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged spell attacks set`() throws {
        try testCodable(
            json: """
            [
                "M",
                "R"
            ]
            """,
            value: Set<SpellAttack>([
                .melee,
                .ranged,
            ]),
            configuration: .tag,
        )
    }
}

struct SpellcastingTagCodableTests {
    @Test(arguments: SpellcastingTag.allCases)
    func `Spellcasting tags`(spellcastingTag: SpellcastingTag) throws {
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

struct SpellMiscTagCodableTests {
    @Test(arguments: SpellMiscTag.tags)
    func `Tagged spell misc tags`(spellMiscTag: SpellMiscTag, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: spellMiscTag,
            configuration: .tag,
        )
    }

    @Test
    func `Tagged spell misc tags set`() throws {
        try testCodable(
            json: """
            [
                "HL",
                "SCL"
            ]
            """,
            value: Set<SpellMiscTag>([
                .healing,
                .scalingEffects,
            ]),
            configuration: .tag,
        )
    }
}

struct SpellSchoolCodableTests {
    @Test(arguments: SpellSchool.tags)
    func `Tagged spell schools`(spellSchool: SpellSchool, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: spellSchool,
            configuration: .tag,
        )
    }

    @Test
    func `Unknown tag is the name of a spell school`() throws {
        try testCodable(
            json: """
            "HexCraft"
            """,
            value: SpellSchool(rawValue: "HexCraft"),
            configuration: .tag,
        )
    }

    @Test
    func `Tagged spell schools set`() throws {
        try testCodable(
            json: """
            [
                "A",
                "V"
            ]
            """,
            value: Set<SpellSchool>([
                .abjuration,
                .evocation,
            ]),
            configuration: .tag,
        )
    }
}

struct TraitTagCodableTests {
    @Test(arguments: TraitTag.allCases)
    func `Trait tags`(traitTag: TraitTag) throws {
        try testCodable(
            json: """
            "\(traitTag.rawValue)"
            """,
            value: traitTag,
        )
    }
}

struct TrapTypeCodableTests {
    @Test(arguments: TrapType.tags)
    func `Tagged values`(value: TrapType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: value,
            configuration: .tag,
        )
    }
}

struct VehicleUpgradeTypeCodableTests {
    @Test(arguments: VehicleUpgradeType.tags)
    func `Tagged values`(value: VehicleUpgradeType, tag: String) throws {
        try testCodable(
            json: """
            "\(tag)"
            """,
            value: value,
            configuration: .tag,
        )
    }
}
