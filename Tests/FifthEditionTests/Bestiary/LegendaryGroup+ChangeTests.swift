//
//  LegendaryGroup+ChangeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct LegendaryGroupChangeTests {
    @Test
    func `Changes are made to each list`() throws {
        let legendaryGroup = LegendaryGroup("Red Dragon", source: "MM", lairActions: ["Magma erupts."])
        let change = LegendaryGroup.Change(
            lairActions: [.append(["Lights go out."])],
            regionalEffects: [.append(["The land is dim."])],
            mythicEncounter: [.append(["The dragon returns."])],
        )
        #expect(try legendaryGroup.applying(change) == LegendaryGroup(
            "Red Dragon",
            source: "MM",
            lairActions: ["Magma erupts.", "Lights go out."],
            regionalEffects: ["The land is dim."],
            mythicEncounter: ["The dragon returns."],
        ))
    }
}
