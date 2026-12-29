//
//  ToolTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct GearCodableTests {
    @Test
    func `Gear encodes as uid string`() throws {
        try testCodable(
            json: """
            "Chain Mail|XPHB"
            """,
            value: Gear("Chain Mail|XPHB"),
        )
    }

    @Test
    func `Gear encodes quantity in object`() throws {
        try testCodable(
            json: """
            {
                "item": "Dagger|XPHB",
                "quantity": 4
            }
            """,
            value: Gear("Dagger|XPHB", quantity: 4),
        )
    }

    @Test
    func `Gear encodes displayName in object`() throws {
        try testCodable(
            json: """
            {
                "item": "Dagger|XPHB",
                "displayName": "Unsilvered Dagger"
            }
            """,
            value: Gear("Dagger|XPHB", displayName: "Unsilvered Dagger"),
        )
    }

    @Test
    func `Gear encodes identifier in the case that it is written`() throws {
        try testCodable(
            json: """
            "brass knuckles|Pugilist2024"
            """,
            value: Gear("brass knuckles|Pugilist2024"),
        )
    }

    @Test
    func `Gear without a source throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(Gear.self, from: Data(#""manacles""#.utf8))
        }
    }
}

struct GearComparableTests {
    @Test
    func `Gear compare without regard to case of identifier`() {
        #expect(Gear("dagger|xphb") == Gear("Dagger|XPHB"))
        #expect(!(Gear("dagger|xphb") < Gear("Dagger|XPHB")))
        #expect(!(Gear("Dagger|XPHB") < Gear("dagger|xphb")))
        #expect(Gear("breastplate|xphb") < Gear("Longbow|XPHB"))
    }

    @Test
    func `Gear compare by name`() {
        #expect(Gear("Breastplate|XPHB") < Gear("Longbow|XPHB"))
    }

    @Test
    func `Gear compare by displayName`() {
        #expect(Gear("Manacles|XPHB", displayName: "Leather Cuffs") < Gear("Longbow|XPHB"))
    }

    static let ordered: [Gear] = [
        Gear("Breastplate|XPHB"),
        Gear("Dagger|PHB"),
        Gear("Dagger|XPHB"),
        Gear("Dagger|XPHB", quantity: 4),
        Gear("Dagger|XPHB", displayName: "Dagger"),
        Gear("Knife|XPHB", displayName: "Dagger"),
        Gear("Manacles|XPHB", displayName: "Leather Cuffs"),
        Gear("Longbow|XPHB"),
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: Gear) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: Gear),
        rhs: (offset: Int, element: Gear),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: Gear) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}

struct GearFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `gear() formats name`() {
        let gear = Gear("Manacles|XPHB")

        let formatter = Gear.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(gear)
        #expect(formatted == "Manacles")

        let attributed = formatter.attributed.format(gear)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.gear == gear)
    }

    @Test
    func `gear() capitalizes name`() {
        let gear = Gear("helm of domination|wow")

        let formatter = Gear.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(gear)
        #expect(formatted == "Helm of Domination")

        let attributed = formatter.attributed.format(gear)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.gear == gear)
    }

    @Test
    func `gear() formats display name`() {
        let gear = Gear("Manacles|XPHB",
                        displayName: "Leather Cuffs")

        let formatter = Gear.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(gear)
        #expect(formatted == "Leather Cuffs")

        let attributed = formatter.attributed.format(gear)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.gear == gear)
    }

    @Test
    func `gear() formats quantity with plural name`() {
        let gear = Gear("Longbow|XPHB",
                        quantity: 2)

        let formatter = Gear.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(gear)
        #expect(formatted == "Longbows (2)")

        let attributed = formatter.attributed.format(gear)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.gear == gear)
    }
}

struct GearInitTests {
    @Test
    func `init(_:) initializes identifier`() {
        let gear = Gear("Manacles|XPHB")
        #expect(gear.uid == "Manacles|XPHB")
    }

    @Test
    func `init(_:displayName:) initializes display name`() {
        let gear = Gear("Manacles|XPHB", displayName: "Leather Cuffs")
        #expect(gear.displayName == "Leather Cuffs")
    }

    @Test
    func `init(_:quantity:) initializes quantity`() {
        let gear = Gear("Manacles|XPHB", quantity: 2)
        #expect(gear.quantity == 2)
    }

    @Test
    func `init(_:) defaults quantity to 1`() {
        let gear = Gear("Manacles|XPHB")
        #expect(gear.quantity == 1)
    }
}

struct ToolCodableTests {
    @Test(arguments: Tool.allCases)
    func `Tool encodes rawValue`(tool: Tool) throws {
        try testCodable(
            json: """
            "\(tool.rawValue)"
            """,
            value: tool,
        )
    }

    @Test
    func `Tool encodes rawValue of unknown tool`() throws {
        try testCodable(
            json: """
            "sonic screwdriver"
            """,
            value: Tool(rawValue: "sonic screwdriver"),
        )
    }
}

struct ToolCodingKeyTests {
    @Test(arguments: Tool.allCases)
    func `Tool encodes rawValue as dictionary key`(tool: Tool) throws {
        try testCodable(
            json: """
            {
                "\(tool.rawValue)": 42
            }
            """,
            value: [
                tool: 42,
            ],
        )
    }

    @Test
    func `Tool encodes unknown tool rawValue as dictionary key`() throws {
        try testCodable(
            json: """
            {
                "sonic screwdriver": 42
            }
            """,
            value: [
                Tool(rawValue: "sonic screwdriver"): 42,
            ],
        )
    }
}

struct ToolFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test(arguments: Tool.allCases)
    func `tool() formats capitalized rawValue for common tools`(tool: Tool) {
        let formatter = Tool.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(tool)
        #expect(formatted == tool.rawValue.capitalized(with: Self.locale))

        let attributed = formatter.attributed.format(tool)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.tool == tool)
    }

    @Test(arguments: Tool.allCases)
    func `tool(case:) formats lowercased rawValue for common tools`(tool: Tool) {
        let formatter = Tool.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(tool)
        #expect(formatted == tool.rawValue.lowercased(with: Self.locale))

        let attributed = formatter.attributed.format(tool)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.tool == tool)
    }

    @Test(arguments: Tool.FormatStyle.Case.allCases)
    func `tool(case:) formats unknown name as written`(case: Tool.FormatStyle.Case) {
        let tool = Tool(rawValue: "sonic Screwdriver")

        let formatter = Tool.FormatStyle(case: `case`).locale(Self.locale)
        let formatted = formatter.format(tool)
        #expect(formatted == "sonic Screwdriver")

        let attributed = formatter.attributed.format(tool)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.tool == tool)
    }
}

struct ToolRawRepresentableTests {
    static let expectedValues: [(Tool, String)] = [
        (.artisansTools, "artisan's tools"),

        (.alchemistsSupplies, "alchemist's supplies"),
        (.brewersSupplies, "brewer's supplies"),
        (.calligraphersSupplies, "calligrapher's supplies"),
        (.carpentersTools, "carpenter's tools"),
        (.cartographersTools, "cartographer's tools"),
        (.cobblersTools, "cobbler's tools"),
        (.cooksUtensils, "cook's utensils"),
        (.glassblowersTools, "glassblower's tools"),
        (.jewelersTools, "jeweler's tools"),
        (.leatherworkersTools, "leatherworker's tools"),
        (.masonsTools, "mason's tools"),
        (.paintersSupplies, "painter's supplies"),
        (.pottersTools, "potter's tools"),
        (.smithsTools, "smith's tools"),
        (.tinkersTools, "tinker's tools"),
        (.weaversTools, "weaver's tools"),
        (.woodcarversTools, "woodcarver's tools"),

        (.disguiseKit, "disguise kit"),
        (.forgeryKit, "forgery kit"),

        (.gamingSet, "gaming set"),
        (.dragonchessSet, "dragonchess set"),
        (.diceSet, "dice set"),
        (.playingCardSet, "playing card set"),
        (.playingCards, "playing cards"),
        (.threeDragonAnteSet, "three-dragon ante set"),

        (.herbalismKit, "herbalism kit"),

        (.musicalInstrument, "musical instrument"),
        (.bagpipes, "bagpipes"),
        (.drum, "drum"),
        (.dulcimer, "dulcimer"),
        (.flute, "flute"),
        (.horn, "horn"),
        (.lute, "lute"),
        (.lyre, "lyre"),
        (.panFlute, "pan flute"),
        (.shawm, "shawm"),
        (.viol, "viol"),

        (.navigatorsTools, "navigator's tools"),
        (.thievesTools, "thieves' tools"),
        (.poisonersKit, "poisoner's kit"),

        (.vehicles, "vehicles"),
        (.vehiclesAir, "vehicles (air)"),
        (.vehiclesLand, "vehicles (land)"),
        (.vehiclesWater, "vehicles (water)"),
        (.vehiclesSpace, "vehicles (space)"),
    ]

    @Test(arguments: expectedValues)
    func `init(rawValue:) sets known case`(tool: Tool, rawValue: String) {
        #expect(Tool(rawValue: rawValue) == tool)
    }

    @Test
    func `init(rawValue:) sets other for unknown case`() {
        #expect(Tool(rawValue: "sonic screwdriver") == Tool(rawValue: "sonic screwdriver"))
    }

    @Test(arguments: expectedValues)
    func `rawValue has expected value`(tool: Tool, rawValue: String) {
        #expect(tool.rawValue == rawValue)
    }

    @Test
    func `rawValue has expected value for unknown case`() {
        let tool = Tool(rawValue: "sonic screwdriver")
        #expect(tool.rawValue == "sonic screwdriver")
    }
}
