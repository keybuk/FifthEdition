//
//  TypeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/26/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct AlignmentComparableTests {
    @Test(arguments: zip(Alignment.allCases, Alignment.allCases.dropFirst()))
    func `Alignment smaller than next`(a: Alignment, b: Alignment) {
        #expect(a < b)
    }
}

struct AlignmentRawRepresentableTests {
    static let expectedValues: [(Alignment, String)] = [
        (.lawfulGood, "lawful good"),
        (.lawfulNeutral, "lawful neutral"),
        (.lawfulEvil, "lawful evil"),
        (.neutralGood, "neutral good"),
        (.neutral, "neutral"),
        (.neutralEvil, "neutral evil"),
        (.chaoticGood, "chaotic good"),
        (.chaoticNeutral, "chaotic neutral"),
        (.chaoticEvil, "chaotic evil"),
    ]

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(alignment: Alignment, rawValue: String) {
        #expect(alignment.rawValue == rawValue)
    }
}

struct CreatureTypeCodableTests {
    @Test(arguments: CreatureType.allCases)
    func `CreatureType is encoded as rawValue`(creatureType: CreatureType) throws {
        try testCodable(
            json: """
            "\(creatureType.rawValue)"
            """,
            value: creatureType,
        )
    }

    @Test
    func `Unknown CreatureType is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "dolphin"
            """,
            value: CreatureType(rawValue: "dolphin"),
        )
    }
}

struct CreatureTypeRawRepresentableTests {
    static let expectedValues: [(CreatureType, String)] = [
        (.aberration, "aberration"),
        (.beast, "beast"),
        (.celestial, "celestial"),
        (.construct, "construct"),
        (.dragon, "dragon"),
        (.elemental, "elemental"),
        (.fey, "fey"),
        (.fiend, "fiend"),
        (.giant, "giant"),
        (.humanoid, "humanoid"),
        (.monstrosity, "monstrosity"),
        (.ooze, "ooze"),
        (.plant, "plant"),
        (.undead, "undead"),
        (.vehicle, "vehicle"),
        (.special, "special"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(creatureType: CreatureType, rawValue: String) {
        #expect(CreatureType(rawValue: rawValue) == creatureType)
    }

    @Test
    func `init(rawValue:) sets unknown case`() {
        #expect(CreatureType(rawValue: "dolphin") == CreatureType(rawValue: "dolphin"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(creatureType: CreatureType, rawValue: String) {
        #expect(creatureType.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let creatureType = CreatureType(rawValue: "dolphin")
        #expect(creatureType.rawValue == "dolphin")
    }
}

struct DragonAgeCodableTests {
    @Test(arguments: DragonAge.allCases)
    func `DragonAge is encoded as rawValue`(dragonAge: DragonAge) throws {
        try testCodable(
            json: """
            "\(dragonAge.rawValue)"
            """,
            value: dragonAge,
        )
    }

    @Test
    func `Unknown DragonAge is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "geriatric"
            """,
            value: DragonAge(rawValue: "geriatric"),
        )
    }
}

struct DragonAgeRawRepresentableTests {
    static let expectedValues: [(DragonAge, String)] = [
        (.young, "young"),
        (.adult, "adult"),
        (.wyrmling, "wyrmling"),
        (.greatwyrm, "greatwyrm"),
        (.ancient, "ancient"),
        (.aspect, "aspect"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(dragonAge: DragonAge, rawValue: String) {
        #expect(DragonAge(rawValue: rawValue) == dragonAge)
    }

    @Test
    func `init(rawValue:) sets unknown case`() {
        #expect(DragonAge(rawValue: "geriatric") == DragonAge(rawValue: "geriatric"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(dragonAge: DragonAge, rawValue: String) {
        #expect(dragonAge.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let dragonAge = DragonAge(rawValue: "geriatric")
        #expect(dragonAge.rawValue == "geriatric")
    }
}

struct DragonColorCodableTests {
    @Test(arguments: DragonColor.allCases)
    func `DragonColor is encoded as rawValue`(dragonColor: DragonColor) throws {
        try testCodable(
            json: """
            "\(dragonColor.rawValue)"
            """,
            value: dragonColor,
        )
    }

    @Test
    func `Unknown DragonColor is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "octarine"
            """,
            value: DragonColor(rawValue: "octarine"),
        )
    }
}

struct DragonColorRawRepresentableTests {
    static let expectedValues: [(DragonColor, String)] = [
        (.black, "black"),
        (.blue, "blue"),
        (.green, "green"),
        (.red, "red"),
        (.white, "white"),
        (.brass, "brass"),
        (.bronze, "bronze"),
        (.copper, "copper"),
        (.gold, "gold"),
        (.silver, "silver"),
        (.deep, "deep"),
        (.spirit, "spirit"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(dragonColor: DragonColor, rawValue: String) {
        #expect(DragonColor(rawValue: rawValue) == dragonColor)
    }

    @Test
    func `init(rawValue:) sets unknown case`() {
        #expect(DragonColor(rawValue: "octarine") == DragonColor(rawValue: "octarine"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(dragonColor: DragonColor, rawValue: String) {
        #expect(dragonColor.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let dragonColor = DragonColor(rawValue: "octarine")
        #expect(dragonColor.rawValue == "octarine")
    }
}

struct SidekickTypeCodableTests {
    @Test(arguments: SidekickType.allCases)
    func `Sidekick type is encoded as rawValue`(sidekickType: SidekickType) throws {
        try testCodable(
            json: """
            "\(sidekickType.rawValue)"
            """,
            value: sidekickType,
        )
    }

    @Test
    func `Unknown sidekick type is encoded as rawValue`() throws {
        try testCodable(
            json: """
            "lawyer"
            """,
            value: SidekickType(rawValue: "lawyer"),
        )
    }
}

struct SidekickTypeRawRepresentableTests {
    static let expectedValues: [(SidekickType, String)] = [
        (.expert, "expert"),
        (.spellcaster, "spellcaster"),
        (.warrior, "warrior"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(sidekickType: SidekickType, rawValue: String) {
        #expect(SidekickType(rawValue: rawValue) == sidekickType)
    }

    @Test
    func `init(rawValue:) sets unknown case`() {
        #expect(SidekickType(rawValue: "lawyer") == SidekickType(rawValue: "lawyer"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(sidekickType: SidekickType, rawValue: String) {
        #expect(sidekickType.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let sidekickType = SidekickType(rawValue: "lawyer")
        #expect(sidekickType.rawValue == "lawyer")
    }
}

struct SizeCodableTests {
    static let expectedCoding: [(Size, String)] = [
        (.fine, "F"),
        (.diminutive, "D"),
        (.tiny, "T"),
        (.small, "S"),
        (.medium, "M"),
        (.large, "L"),
        (.huge, "H"),
        (.gargantuan, "G"),
        (.colossal, "C"),
        (.varies, "V"),
    ]

    @Test(arguments: expectedCoding)
    func `Size encodes as string`(size: Size, codingValue: String) throws {
        try testCodable(
            json: """
            "\(codingValue)"
            """,
            value: size,
        )
    }
}

struct SizeComparableTests {
    @Test(arguments: zip(Size.allCases, Size.allCases.dropFirst()))
    func `Size smaller than next`(a: Size, b: Size) {
        #expect(a < b)
    }
}

struct TagCodableTests {
    @Test
    func `Tag encoded as raw string`() throws {
        try testCodable(
            json: """
            "devil"
            """,
            value: Tag("devil"),
        )
    }

    @Test
    func `Tag with prefix encoded as object`() throws {
        try testCodable(
            json: """
            {
                "tag": "human",
                "prefix": "chondathan"
            }
            """,
            value: Tag("human", prefix: "chondathan"),
        )
    }

    @Test
    func `Tag with hidden prefix encoded as object`() throws {
        try testCodable(
            json: """
            {
                "tag": "elf",
                "prefix": "drow",
                "prefixHidden": true,
            }
            """,
            value: Tag("elf", prefix: "drow", isHidden: true),
        )
    }
}

struct TagComparableTests {
    @Test
    func `Tag compare by value`() {
        #expect(Tag("devil") < Tag("fiend"))
    }

    @Test
    func `Tag compare including prefix`() {
        #expect(Tag("human", prefix: "chondathan") < Tag("devil"))
    }

    @Test
    func `Tag compare ignoring hidden prefix`() {
        #expect(Tag("devil") < Tag("elf", prefix: "drow", isHidden: true))
    }
}

struct TagInitTests {
    @Test
    func `init(_:) sets tag`() {
        let tag = FifthEdition.Tag("devil")
        #expect(tag.tag == "devil")
    }

    @Test
    func `init(_:prefix:) sets tag and prefix`() {
        let tag = FifthEdition.Tag("elf", prefix: "dusk")
        #expect(tag.tag == "elf")
        #expect(tag.prefix == "dusk")
    }

    @Test
    func `init(_:prefix:isHidden:) sets tag, prefix and hidden`() {
        let tag = FifthEdition.Tag("elf", prefix: "dusk", isHidden: true)
        #expect(tag.tag == "elf")
        #expect(tag.prefix == "dusk")
        #expect(tag.isPrefixHidden == true)
    }

    @Test
    func `init(stringLiteral:) sets tag`() {
        let tag: FifthEdition.Tag = "devil"
        #expect(tag == Tag("devil"))
    }
}
