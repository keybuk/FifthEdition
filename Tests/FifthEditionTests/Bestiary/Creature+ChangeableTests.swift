//
//  Creature+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct CreatureChangeableTests {
    static let goblin = Creature(name: "Goblin",
                                 source: "MM",
                                 damageResistances: [.damage(.cold)],
                                 languages: Creature.Languages(strings: ["Common", "Goblin"]),
                                 trait: [Creature.Trait("Nimble Escape", entries: ["The goblin can hide."])],
                                 action: [Creature.Action("Scimitar", entries: ["The goblin hits."])],
                                 miscTags: [.hasAreasOfEffect])

    @Test
    func `applying(_:) changes each property`() throws {
        let creature = try Self.goblin.applying(Creature.Change(
            damageResistances: [.append([.damage(.fire)])],
            languages: [.append(["Sylvan"])],
            trait: [.removeNamed(["Nimble Escape"])],
            action: [.append([Creature.Action("Shortbow", entries: ["The goblin shoots."])])],
            miscTags: [.removeAll],
        ))
        #expect(creature.damageResistances == [.damage(.cold), .damage(.fire)])
        #expect(creature.languages.strings == ["Common", "Goblin", "Sylvan"])
        #expect(creature.trait == [])
        #expect(creature.action.map(\.name) == ["Scimitar", "Shortbow"])
        #expect(creature.miscTags == [])
    }

    @Test
    func `applying(_:) makes each property's changes in order`() throws {
        let creature = try Self.goblin.applying(Creature.Change(
            action: [.removeAll, .append([Creature.Action("Shortbow", entries: ["The goblin shoots."])])],
        ))
        #expect(creature.action.map(\.name) == ["Shortbow"])
    }

    @Test
    func `applying(_:) changes the text of every list of entries last`() throws {
        let creature = try Self.goblin.applying(Creature.Change(
            action: [.append([Creature.Action("Shortbow", entries: ["The goblin shoots."])])],
            entries: [.replace(Replacement("goblin", replacement: "hobgoblin"))],
        ))
        #expect(creature.trait.flatMap(\.entries) == ["The hobgoblin can hide."])
        #expect(creature.action.flatMap(\.entries) == ["The hobgoblin hits.", "The hobgoblin shoots."])
    }

    @Test
    func `applying(_:) fills variables from the creature`() throws {
        let creature = try Self.goblin.applying(Creature.Change(
            trait: [.append([Creature.Trait("<$name$> Rage", entries: ["Angry."])])],
        ))
        #expect(creature.trait.map(\.name) == ["Nimble Escape", "Goblin Rage"])
    }

    @Test
    func `applying(_:) throws when a change can't be made`() {
        #expect(throws: CopyError.missingName("Bite")) {
            try Self.goblin.applying(Creature.Change(action: [.removeNamed(["Bite"])]))
        }
    }
}
