//
//  CreatureTypesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureTypesFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `creatureTypes() formats sorted list of capitalized names`() throws {
        let types = CreatureTypes([.dragon, .aberration])

        let formatter = CreatureTypes.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(types)
        #expect(formatted == "Aberration or Dragon")

        let attributed = formatter.attributed.format(types)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == types)

        var range = try #require(attributed.range(of: "Aberration"))
        #expect(attributed[range].creatureType == .aberration)

        range = try #require(attributed.range(of: "Dragon"))
        #expect(attributed[range].creatureType == .dragon)
    }

    @Test
    func `creatureTypes(case:) formats sorted list of lowercased names`() throws {
        let types = CreatureTypes([.dragon, .aberration])

        let formatter = CreatureTypes.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(types)
        #expect(formatted == "aberration or dragon")

        let attributed = formatter.attributed.format(types)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == types)

        var range = try #require(attributed.range(of: "aberration"))
        #expect(attributed[range].creatureType == .aberration)

        range = try #require(attributed.range(of: "dragon"))
        #expect(attributed[range].creatureType == .dragon)
    }

    @Test
    func `creatureTypes() formats sorted list of capitalized plural names for swarm`() throws {
        let types = CreatureTypes([.dragon, .monstrosity, .undead], swarmSize: .medium)

        let formatter = CreatureTypes.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(types)
        #expect(formatted == "swarm of Medium Dragons, Monstrosities, or Undead")

        let attributed = formatter.attributed.format(types)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == types)

        var range = try #require(attributed.range(of: "Medium"))
        #expect(attributed[range].size == .medium)

        range = try #require(attributed.range(of: "Dragons"))
        #expect(attributed[range].creatureType == .dragon)

        range = try #require(attributed.range(of: "Monstrosities"))
        #expect(attributed[range].creatureType == .monstrosity)

        range = try #require(attributed.range(of: "Undead"))
        #expect(attributed[range].creatureType == .undead)
    }

    @Test
    func `creatureTypes(case:) formats sorted list of lowercased plural names for swarm`() throws {
        let types = CreatureTypes([.dragon, .monstrosity, .undead], swarmSize: .medium)

        let formatter = CreatureTypes.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(types)
        #expect(formatted == "swarm of Medium dragons, monstrosities, or undead")

        let attributed = formatter.attributed.format(types)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == types)

        var range = try #require(attributed.range(of: "Medium"))
        #expect(attributed[range].size == .medium)

        range = try #require(attributed.range(of: "dragons"))
        #expect(attributed[range].creatureType == .dragon)

        range = try #require(attributed.range(of: "monstrosities"))
        #expect(attributed[range].creatureType == .monstrosity)

        range = try #require(attributed.range(of: "undead"))
        #expect(attributed[range].creatureType == .undead)
    }

    @Test
    func `creatureTypes(case:size:) formats sorted list of lowercased plural names and swarm size`() throws {
        let creatureType = CreatureTypes([.dragon, .monstrosity, .undead], swarmSize: .medium)

        let formatter = CreatureTypes.FormatStyle(case: .lowercased, size: .lowercased).locale(Self.locale)
        let formatted = formatter.format(creatureType)
        #expect(formatted == "swarm of medium dragons, monstrosities, or undead")

        let attributed = formatter.attributed.format(creatureType)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == creatureType)

        var range = try #require(attributed.range(of: "medium"))
        #expect(attributed[range].size == .medium)

        range = try #require(attributed.range(of: "dragons"))
        #expect(attributed[range].creatureType == .dragon)

        range = try #require(attributed.range(of: "monstrosities"))
        #expect(attributed[range].creatureType == .monstrosity)

        range = try #require(attributed.range(of: "undead"))
        #expect(attributed[range].creatureType == .undead)
    }

    @Test
    func `creatureTypes() formats capitalized tags`() throws {
        let creatureType = CreatureTypes(.humanoid, tags: [Tag("elf", prefix: "dusk", isHidden: true)])

        let formatter = CreatureTypes.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(creatureType)
        #expect(formatted == "Humanoid (Elf)")

        let attributed = formatter.attributed.format(creatureType)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == creatureType)

        var range = try #require(attributed.range(of: "Humanoid"))
        #expect(attributed[range].creatureType == .humanoid)

        range = try #require(attributed.range(of: "Elf"))
        #expect(attributed[range].tag == creatureType.tags.first)
    }

    @Test
    func `creatureTypes(case:) formats lowercased tags`() throws {
        let creatureType = CreatureTypes(.humanoid, tags: [Tag("elf", prefix: "dusk", isHidden: true)])

        let formatter = CreatureTypes.FormatStyle(case: .lowercased).locale(Self.locale)
        let formatted = formatter.format(creatureType)
        #expect(formatted == "humanoid (elf)")

        let attributed = formatter.attributed.format(creatureType)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == creatureType)

        var range = try #require(attributed.range(of: "humanoid"))
        #expect(attributed[range].creatureType == .humanoid)

        range = try #require(attributed.range(of: "elf"))
        #expect(attributed[range].tag == creatureType.tags.first)
    }

    @Test
    func `creatureTypes() formats note`() throws {
        let creatureType = CreatureTypes([.fey, .monstrosity], note: "depending on time-of-day")

        let formatter = CreatureTypes.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(creatureType)
        #expect(formatted == "Fey or Monstrosity depending on time-of-day")

        let attributed = formatter.attributed.format(creatureType)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == creatureType)

        var range = try #require(attributed.range(of: "Fey"))
        #expect(attributed[range].creatureType == .fey)

        range = try #require(attributed.range(of: "Monstrosity"))
        #expect(attributed[range].creatureType == .monstrosity)
    }

    @Test
    func `creatureTypes() formats type note after tags`() throws {
        let creatureType = CreatureTypes(.humanoid, tags: ["elf"], typeNote: "(or the type of its ancestor)")

        let formatter = CreatureTypes.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(creatureType)
        #expect(formatted == "Humanoid (Elf) (or the type of its ancestor)")

        let attributed = formatter.attributed.format(creatureType)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == creatureType)

        var range = try #require(attributed.range(of: "Humanoid"))
        #expect(attributed[range].creatureType == .humanoid)

        range = try #require(attributed.range(of: "Elf"))
        #expect(attributed[range].tag == creatureType.tags.first)
    }

    @Test
    func `creatureTypes() formats type note after note`() {
        let creatureType = CreatureTypes([.fey, .monstrosity],
                                         note: "depending on time-of-day",
                                         typeNote: "(your choice)")

        let formatter = CreatureTypes.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(creatureType)
        #expect(formatted == "Fey or Monstrosity depending on time-of-day (your choice)")

        let attributed = formatter.attributed.format(creatureType)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == creatureType)
    }

    @Test
    func `creatureTypes() does not format hidden type`() {
        let creatureType = CreatureTypes(.special,
                                         tags: ["shapechanger"],
                                         note: "while transformed",
                                         isHidden: true)

        let formatter = CreatureTypes.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(creatureType)
        #expect(formatted == "")

        let attributed = formatter.attributed.format(creatureType)
        #expect(String(attributed.characters) == formatted)
    }

    @Test
    func `creatureTypes() formats only type note of hidden type`() {
        let creatureType = CreatureTypes(.special,
                                         isHidden: true,
                                         typeNote: "(Your Creature Type Doesn't Change)")

        let formatter = CreatureTypes.FormatStyle().locale(Self.locale)
        let formatted = formatter.format(creatureType)
        #expect(formatted == "(Your Creature Type Doesn't Change)")

        let attributed = formatter.attributed.format(creatureType)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.creatureTypes == creatureType)
    }
}

struct CreatureTypesInitTests {
    @Test
    func `init(_:) sets single type`() {
        let types = CreatureTypes(.aberration)
        #expect(types.types == [.aberration])
    }

    @Test
    func `init(_:) sets multiple types`() {
        let types = CreatureTypes([.fey, .monstrosity])
        #expect(types.types == [.fey, .monstrosity])
    }

    @Test
    func `init(_:tags:) sets type and tags`() {
        let types = CreatureTypes(.humanoid, tags: [Tag("elf", prefix: "dusk", isHidden: true)])
        #expect(types.types == [.humanoid])
        #expect(types.tags == [Tag("elf", prefix: "dusk", isHidden: true)])
    }

    @Test
    func `init(_:tags:) sets types and tags`() {
        let types = CreatureTypes([.humanoid, .fey], tags: [Tag("elf", prefix: "dusk", isHidden: true)])
        #expect(types.types == [.humanoid, .fey])
        #expect(types.tags == [Tag("elf", prefix: "dusk", isHidden: true)])
    }

    @Test
    func `init(_:note:) sets type and note`() {
        let types = CreatureTypes(.monstrosity, note: "after midnight")
        #expect(types.types == [.monstrosity])
        #expect(types.note == "after midnight")
    }

    @Test
    func `init(_:note:) sets types and note`() {
        let types = CreatureTypes([.fey, .monstrosity], note: "depending on feeding time")
        #expect(types.types == [.fey, .monstrosity])
        #expect(types.note == "depending on feeding time")
    }

    @Test
    func `init(_:typeNote:) sets type and typeNote`() {
        let types = CreatureTypes(.special, typeNote: "(Your Creature Type Doesn't Change)")
        #expect(types.types == [.special])
        #expect(types.typeNote == "(Your Creature Type Doesn't Change)")
    }

    @Test
    func `init(_:typeNote:) sets types and typeNote`() {
        let types = CreatureTypes([.fey, .monstrosity], typeNote: "(your choice)")
        #expect(types.types == [.fey, .monstrosity])
        #expect(types.typeNote == "(your choice)")
    }

    @Test
    func `init(_:swarmSize) sets type and swarmSize`() {
        let types = CreatureTypes(.beast, swarmSize: .medium)
        #expect(types.types == [.beast])
        #expect(types.swarmSize == .medium)
    }

    @Test
    func `init(_:swarmSize) sets types and swarmSize`() {
        let types = CreatureTypes([.beast, .monstrosity], swarmSize: .medium)
        #expect(types.types == [.beast, .monstrosity])
        #expect(types.swarmSize == .medium)
    }

    @Test
    func `init(arrayLiteral:) sets type`() {
        let types: CreatureTypes = [.fey, .monstrosity]
        #expect(types.types == [.fey, .monstrosity])
    }
}
