//
//  Entry+FlowBlock+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryFlowBlockChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.FlowBlock(name: "wolf", entries: ["wolf"])
        #expect(try value.applying(Self.change) == Entry.FlowBlock(name: "wolf", entries: ["dog"]))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.FlowBlock(name: "wolf", entries: ["wolf"])
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .FlowBlock(
                name: "dog",
                entries: ["wolf"],
            ))
    }
}
