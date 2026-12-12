//
//  ResourceTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct HabitatCodableTests {
    @Test(arguments: Habitat.allCases)
    func `Habitat encodes rawValue`(habitat: Habitat) throws {
        try testCodable(
            json: """
            "\(habitat.rawValue)"
            """,
            value: habitat,
        )
    }

    @Test
    func `Habitat encodes rawValue of unknown habitat`() throws {
        try testCodable(
            json: """
            "interstellar"
            """,
            value: Habitat(rawValue: "interstellar"),
        )
    }
}

struct HabitatRawRepresentableTests {
    static let expectedValues: [(Habitat, String)] = [
        (.any, "any"),
        (.underwater, "underwater"),
        (.coastal, "coastal"),
        (.mountain, "mountain"),
        (.grassland, "grassland"),
        (.hill, "hill"),
        (.arctic, "arctic"),
        (.urban, "urban"),
        (.forest, "forest"),
        (.swamp, "swamp"),
        (.underdark, "underdark"),
        (.desert, "desert"),
        (.badlands, "badlands"),
        (.farmland, "farmland"),
        (.planar, "planar"),
        (.planarTransitive, "planar, transitive"),
        (.planarElemental, "planar, elemental"),
        (.planarInner, "planar, inner"),
        (.planarUpper, "planar, upper"),
        (.planarLower, "planar, lower"),
        (.planarFeywild, "planar, feywild"),
        (.planarShadowfell, "planar, shadowfell"),
        (.planarWater, "planar, water"),
        (.planarEarth, "planar, earth"),
        (.planarFire, "planar, fire"),
        (.planarAir, "planar, air"),
        (.planarOoze, "planar, ooze"),
        (.planarMagma, "planar, magma"),
        (.planarAsh, "planar, ash"),
        (.planarIce, "planar, ice"),
        (.planarElementalChaos, "planar, elemental chaos"),
        (.planarEthereal, "planar, ethereal"),
        (.planarAstral, "planar, astral"),
        (.planarArborea, "planar, arborea"),
        (.planarArcadia, "planar, arcadia"),
        (.planarBeastlands, "planar, beastlands"),
        (.planarBytopia, "planar, bytopia"),
        (.planarElysium, "planar, elysium"),
        (.planarMountCelestia, "planar, mount celestia"),
        (.planarYsgard, "planar, ysgard"),
        (.planarAbyss, "planar, abyss"),
        (.planarAcheron, "planar, acheron"),
        (.planarCarceri, "planar, carceri"),
        (.planarGehenna, "planar, gehenna"),
        (.planarHades, "planar, hades"),
        (.planarNineHells, "planar, nine hells"),
        (.planarPandemonium, "planar, pandemonium"),
        (.planarLimbo, "planar, limbo"),
        (.planarMechanus, "planar, mechanus"),
        (.planarOutlands, "planar, outlands"),
        (.planarEmeraldDream, "planar, emerald dream"),
        (.planarTwistingNether, "planar, twisting nether"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(habitat: Habitat, rawValue: String) {
        #expect(Habitat(rawValue: rawValue) == habitat)
    }

    @Test
    func `init(rawValue:) sets unknown case`() {
        #expect(Habitat(rawValue: "interstellar") == Habitat(rawValue: "interstellar"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(habitat: Habitat, rawValue: String) {
        #expect(habitat.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let habitat = Habitat(rawValue: "interstellar")
        #expect(habitat.rawValue == "interstellar")
    }
}

struct ResourceComparableTests {
    @Test
    func `resource(:_) compare by average`() {
        #expect(Resource.resource(DiceNotation(.d6, count: 4, modifier: 10))
            < Resource.resource(DiceNotation(.d8, count: 4, modifier: 10)))
    }

    @Test
    func `resource(:_) compare by average uses value`() {
        #expect(Resource.resource(DiceNotation(.d6, count: 4, modifier: 10), value: 14)
            < Resource.resource(DiceNotation(.d6, count: 4, modifier: 10)))
    }

    @Test
    func `value(:_) compare by average`() {
        #expect(Resource.value(14, formula: "coin toss") < Resource.value(15, formula: "coin toss"))
    }

    @Test
    func `resource(:_) compare to value(:_) by average`() {
        #expect(Resource.resource(DiceNotation(.d6, count: 4, modifier: 10))
            < Resource.value(25, formula: "coin toss"))
    }

    @Test
    func `resource(:_) compare to value(:_) by given value`() {
        #expect(Resource.resource(DiceNotation(.d6, count: 4, modifier: 10), value: 14)
            < Resource.value(15, formula: "coin toss"))
    }

    @Test
    func `value(:_) compare to resource(:_) by average`() {
        #expect(Resource.value(20, formula: "coin toss") <
            Resource.resource(DiceNotation(.d6, count: 4, modifier: 10)))
    }

    @Test
    func `value(:_) compare to resource(:_) by given value`() {
        #expect(Resource.value(10, formula: "coin toss") <
            Resource.resource(DiceNotation(.d6, count: 4, modifier: 10), value: 14))
    }
}

struct ResourceInitTests {
    @Test
    func `init(integerLiteral:) sets value`() {
        let resource: Resource = 10
        #expect(resource == .value(10))
    }

    @Test
    func `init(stringLiteral:) sets resource`() {
        let resource: Resource = "4d6 + 10"
        #expect(resource == .resource(DiceNotation(.d6, count: 4, modifier: 10)))
    }
}

struct TreasureCodableTests {
    @Test(arguments: Treasure.allCases)
    func `Treasure encodes rawValue`(treasure: Treasure) throws {
        try testCodable(
            json: """
            "\(treasure.rawValue)"
            """,
            value: treasure,
        )
    }

    @Test
    func `Treasure encodes rawValue of unknown treasure`() throws {
        try testCodable(
            json: """
            "friends met"
            """,
            value: Treasure(rawValue: "friends met"),
        )
    }
}

struct TreasureRawRepresentableTests {
    static let expectedValues: [(Treasure, String)] = [
        (.any, "any"),
        (.individual, "individual"),
        (.arcana, "arcana"),
        (.armaments, "armaments"),
        (.implements, "implements"),
        (.relics, "relics"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(treasure: Treasure, rawValue: String) {
        #expect(Treasure(rawValue: rawValue) == treasure)
    }

    @Test
    func `init(rawValue:) sets unknown case`() {
        #expect(Treasure(rawValue: "friends met") == Treasure(rawValue: "friends met"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(treasure: Treasure, rawValue: String) {
        #expect(treasure.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let treasure = Treasure(rawValue: "friends met")
        #expect(treasure.rawValue == "friends met")
    }
}
