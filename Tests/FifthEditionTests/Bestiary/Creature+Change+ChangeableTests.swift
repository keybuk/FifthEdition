//
//  Creature+Change+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct CreatureChangeChangeableTests {
    static let variables = TextChange.replaceVariables(CopyVariables(name: "Goblin",
                                                                     shortName: "the goblin",
                                                                     proficiencyBonus: 2))

    @Test
    func `applying(_:) fills variables in the items a change adds`() throws {
        let change = Creature.Change(
            languages: [.append(["<$name$>ish"])],
            trait: [.append([Creature.Trait("<$name$> Trick", entries: ["The <$name$> hides."])])],
            action: [.append([Creature.Action("Stab", entries: ["The <$name$> stabs."])])],
            reactionHeader: [.append(["The <$name$> reacts."])],
        )
        #expect(try change.applying(Self.variables) == Creature.Change(
            languages: [.append(["Goblinish"])],
            trait: [.append([Creature.Trait("Goblin Trick", entries: ["The Goblin hides."])])],
            action: [.append([Creature.Action("Stab", entries: ["The Goblin stabs."])])],
            reactionHeader: [.append(["The Goblin reacts."])],
        ))
    }

    @Test
    func `applying(_:) fills variables in the text changes`() throws {
        let change = Creature.Change(entries: [.replace(Replacement("wolf", replacement: "<$name$>"))])
        #expect(try change.applying(Self.variables) ==
            Creature.Change(entries: [.replace(Replacement("wolf", replacement: "Goblin"))]))
    }

    @Test
    func `applying(_:) leaves the changes to sets as they are`() throws {
        let change = Creature.Change(damageResistances: [.removeAll], miscTags: [.removeAll])
        #expect(try change.applying(Self.variables) == change)
    }
}
