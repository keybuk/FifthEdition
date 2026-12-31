//
//  CopyDecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Testing
@testable import FifthEdition

struct CopyDecodingConfigurationTests {
    @Test
    func `Adding parents keeps those already held`() {
        let held = Creature(name: "Goblin", source: "MM", passivePerception: .passive(9))
        let goblin = Creature(name: "Goblin", source: "MM", passivePerception: .passive(10))
        let orc = Creature(name: "Orc", source: "MM", passivePerception: .passive(10))

        var configuration = CopyDecodingConfiguration([held.uid: held], editions: [:])
        configuration.addParents([goblin, orc])
        #expect(configuration.parents == [held.uid: held, orc.uid: orc])
    }
}
