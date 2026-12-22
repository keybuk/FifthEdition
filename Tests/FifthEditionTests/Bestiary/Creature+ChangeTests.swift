//
//  Creature+ChangeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct CreatureChangeTests {
    @Test
    func `+ makes the changes of the left first`() {
        let change = Creature.Change(languages: [.append(["Common"])], miscTags: [.append([.inflictsCurse])])
            + Creature.Change(languages: [.append(["Draconic"])], entries: [.addToDC(1)])
        #expect(change == Creature.Change(
            languages: [.append(["Common"]), .append(["Draconic"])],
            miscTags: [.append([.inflictsCurse])],
            entries: [.addToDC(1)],
        ))
    }

    @Test
    func `+= appends the changes of the right`() {
        var change = Creature.Change(trait: [.removeNamed(["Bite"])])
        change += Creature.Change(trait: [.removeNamed(["Claw"])])
        #expect(change.trait == [.removeNamed(["Bite"]), .removeNamed(["Claw"])])
    }
}
