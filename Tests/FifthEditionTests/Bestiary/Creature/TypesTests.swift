//
//  TypesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 7/14/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct CreatureTypesInitTests {
    @Test
    func `init(_:) sets single type`() {
        let types = Creature.Types(.aberration)
        #expect(types.types == [.aberration])
    }

    @Test
    func `init(_:) sets multiple types`() {
        let types = Creature.Types([.fey, .monstrosity])
        #expect(types.types == [.fey, .monstrosity])
    }

    @Test
    func `init(_:tags:) sets type and tags`() {
        let types = Creature.Types(.humanoid, tags: [Tag("elf", prefix: "dusk", isHidden: true)])
        #expect(types.types == [.humanoid])
        #expect(types.tags == [Tag("elf", prefix: "dusk", isHidden: true)])
    }

    @Test
    func `init(_:tags:) sets types and tags`() {
        let types = Creature.Types([.humanoid, .fey], tags: [Tag("elf", prefix: "dusk", isHidden: true)])
        #expect(types.types == [.humanoid, .fey])
        #expect(types.tags == [Tag("elf", prefix: "dusk", isHidden: true)])
    }

    @Test
    func `init(_:note:) sets type and note`() {
        let types = Creature.Types(.monstrosity, note: "after midnight")
        #expect(types.types == [.monstrosity])
        #expect(types.note == "after midnight")
    }

    @Test
    func `init(_:note:) sets types and note`() {
        let types = Creature.Types([.fey, .monstrosity], note: "depending on feeding time")
        #expect(types.types == [.fey, .monstrosity])
        #expect(types.note == "depending on feeding time")
    }

    @Test
    func `init(_:swarmSize) sets type and swarmSize`() {
        let types = Creature.Types(.beast, swarmSize: .medium)
        #expect(types.types == [.beast])
        #expect(types.swarmSize == .medium)
    }

    @Test
    func `init(_:swarmSize) sets types and swarmSize`() {
        let types = Creature.Types([.beast, .monstrosity], swarmSize: .medium)
        #expect(types.types == [.beast, .monstrosity])
        #expect(types.swarmSize == .medium)
    }

    @Test
    func `init(arrayLiteral:) sets type`() {
        let types: Creature.Types = [.fey, .monstrosity]
        #expect(types.types == [.fey, .monstrosity])
    }
}
