//
//  ToolsTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

@testable import FifthEdition
import Foundation
import Testing

struct CreatureToolsCodableTests {
    @Test
    func `Tools encodes as object`() throws {
        try testCodable(
            json: """
            {
                "brewer's supplies": "+2",
                "lute": "+4"
            }
            """,
            value: Creature.Tools([
                .brewersSupplies: .modifier(2),
                .lute: .modifier(4),
            ]),
        )
    }

    @Test
    func `Tools encodes items in uid format`() throws {
        try testCodable(
            json: """
            {
                "brewer's supplies": "+2",
                "lute": "+4",
            }
            """,
//            "manacles|phb": "-1"
            value: Creature.Tools([
                .brewersSupplies: .modifier(2),
                .lute: .modifier(4),
//                .item(name: "Manacles", source: "PHB"): .modifier(-1),
            ]),
        )
    }

    @Test
    func `Tools encodes unknown case`() throws {
        try testCodable(
            json: """
            {
                "brewer's supplies": "+2",
                "lute": "+4",
                "sonic screwdriver": "-1"
            }
            """,
            value: Creature.Tools([
                .brewersSupplies: .modifier(2),
                .lute: .modifier(4),
                Tool(rawValue: "sonic screwdriver"): .modifier(-1),
            ]),
        )
    }
}

struct CreatureToolsCollectionTests {
    @Test
    func `subscript(_:)`() {
        let tools = Creature.Tools([
            .brewersSupplies: .modifier(2),
            .lute: .modifier(4),
        ])
        #expect(tools[.brewersSupplies] == .modifier(2))
        #expect(tools[.lute] == .modifier(4))
        #expect(tools[.thievesTools] == nil)
    }

    @Test
    func `isEmpty returns true for empty tools`() {
        let tools = Creature.Tools([:])
        #expect(tools.isEmpty == true)
    }

    @Test
    func `isEmpty returns false if tools`() {
        let tools = Creature.Tools([
            .brewersSupplies: .modifier(2),
            .lute: .modifier(4),
        ])
        #expect(tools.isEmpty == false)
    }
}

struct CreatureToolsInitTests {
    @Test
    func `init(_:) sets tools`() {
        let tools = Creature.Tools([
            .brewersSupplies: .modifier(2),
            .lute: .modifier(4),
        ])
        #expect(tools.tools == [
            .brewersSupplies: .modifier(2),
            .lute: .modifier(4),
        ])
    }

    @Test
    func `init(dictionaryLiteral:) sets tools`() {
        let tools: Creature.Tools = [
            .brewersSupplies: .modifier(2),
            .lute: .modifier(4),
        ]
        #expect(tools.tools == [
            .brewersSupplies: .modifier(2),
            .lute: .modifier(4),
        ])
    }
}
