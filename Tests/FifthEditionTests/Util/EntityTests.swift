//
//  EntityTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/25/26.
//

import Testing
@testable import FifthEdition

struct EntityCodableTests {
    @Test(arguments: Entity.allCases)
    func `Entity is encoded as rawValue`(_ entity: Entity) throws {
        try testCodable(
            json: """
            "\(entity.rawValue)"
            """,
            value: entity,
        )
    }

    @Test
    func `Unknown entity is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "userManual"
            """,
            value: Entity(rawValue: "userManual"),
        )
    }
}

struct EntityCodingKeyTests {
    @Test(arguments: Entity.allCases)
    func `Entity encodes as dictionary key`(entity: Entity) throws {
        try testCodable(
            json: """
            {
                "\(entity.rawValue)": 42
            }
            """,
            value: [
                entity: 42,
            ],
        )
    }

    @Test
    func `Unknown entity encodes as dictionary key`() throws {
        try testCodable(
            json: """
            {
                "userManual": 42
            }
            """,
            value: [
                Entity(rawValue: "userManual"): 42,
            ],
        )
    }
}

struct EntityFluffTests {
    @Test(arguments: [Entity.creatureFluff, .crochetPatternFluff, .subclassFluff])
    func `Descriptive text is fluff`(entity: Entity) {
        #expect(entity.isFluff)
    }

    @Test(arguments: [Entity.creature, .crochetPattern, .subclass])
    func `Content is not fluff`(entity: Entity) {
        #expect(!entity.isFluff)
    }
}

struct EntityRawRepresentableTests {
    static let expectedValues: [(Entity, String)] = [
        (.action, "action"),
        (.adventure, "adventure"),
        (.adventureData, "adventureData"),
        (.artObjectTable, "artObjects"),
        (.background, "background"),
        (.backgroundFluff, "backgroundFluff"),
        (.baseItem, "baseitem"),
        (.bastionFacility, "facility"),
        (.bastionFacilityFluff, "facilityFluff"),
        (.book, "book"),
        (.bookData, "bookData"),
        (.boon, "boon"),
        (.card, "card"),
        (.characterOption, "charoption"),
        (.characterOptionFluff, "charoptionFluff"),
        (.citation, "citation"),
        (.class, "class"),
        (.classFeature, "classFeature"),
        (.classFluff, "classFluff"),
        (.condition, "condition"),
        (.conditionFluff, "conditionFluff"),
        (.creature, "monster"),
        (.creatureFluff, "monsterFluff"),
        (.creatureTemplate, "monsterTemplate"),
        (.crochetPattern, "crochetPattern"),
        (.crochetPatternFluff, "crochetPatternFluff"),
        (.cult, "cult"),
        (.deck, "deck"),
        (.deity, "deity"),
        (.disease, "disease"),
        (.diseaseFluff, "diseaseFluff"),
        (.dragonHoard, "dragon"),
        (.encounterShape, "encounterShape"),
        (.encounterTableGroup, "encounter"),
        (.feat, "feat"),
        (.featFluff, "featFluff"),
        (.gemstoneTable, "gems"),
        (.hazard, "hazard"),
        (.hazardFluff, "hazardFluff"),
        (.individualTreasure, "individual"),
        (.item, "item"),
        (.itemEntry, "itemEntry"),
        (.itemFluff, "itemFluff"),
        (.itemGroup, "itemGroup"),
        (.itemMastery, "itemMastery"),
        (.itemProperty, "itemProperty"),
        (.itemType, "itemType"),
        (.itemTypeAdditionalEntries, "itemTypeAdditionalEntries"),
        (.language, "language"),
        (.languageFluff, "languageFluff"),
        (.legendaryGroup, "legendaryGroup"),
        (.legendaryGroupTemplate, "legendaryGroupTemplate"),
        (.magicItemTable, "magicItems"),
        (.magicVariant, "magicvariant"),
        (.makebrewCreatureTrait, "makebrewCreatureTrait"),
        (.nameTableGroup, "name"),
        (.object, "object"),
        (.objectFluff, "objectFluff"),
        (.optionalFeature, "optionalfeature"),
        (.optionalFeatureFluff, "optionalfeatureFluff"),
        (.psionic, "psionic"),
        (.recipe, "recipe"),
        (.recipeFluff, "recipeFluff"),
        (.reward, "reward"),
        (.rewardFluff, "rewardFluff"),
        (.rule, "variantrule"),
        (.script, "languageScript"),
        (.sense, "sense"),
        (.skill, "skill"),
        (.species, "race"),
        (.speciesFeature, "raceFeature"),
        (.speciesFluff, "raceFluff"),
        (.spell, "spell"),
        (.spellFluff, "spellFluff"),
        (.status, "status"),
        (.statusFluff, "statusFluff"),
        (.subclass, "subclass"),
        (.subclassFeature, "subclassFeature"),
        (.subclassFluff, "subclassFluff"),
        (.subspecies, "subrace"),
        (.table, "table"),
        (.trap, "trap"),
        (.trapFluff, "trapFluff"),
        (.treasureHoard, "hoard"),
        (.vehicle, "vehicle"),
        (.vehicleFluff, "vehicleFluff"),
        (.vehicleUpgrade, "vehicleUpgrade"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(entity: Entity, rawValue: String) {
        #expect(Entity(rawValue: rawValue) == entity)
    }

    @Test
    func `init(rawValue:) sets other for unknown case`() {
        #expect(Entity(rawValue: "userManual") == Entity(rawValue: "userManual"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(entity: Entity, rawValue: String) {
        #expect(entity.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let entity = Entity(rawValue: "userManual")
        #expect(entity.rawValue == "userManual")
    }
}
