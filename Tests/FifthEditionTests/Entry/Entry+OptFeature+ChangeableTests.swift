//
//  Entry+OptFeature+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryOptFeatureChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.OptFeature(name: "wolf", prerequisite: "wolf", entries: ["wolf"])
        #expect(try value.applying(Self.change) == Entry.OptFeature(
            name: "wolf",
            prerequisite: "dog",
            entries: ["dog"],
        ))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.OptFeature(name: "wolf", prerequisite: "wolf", entries: ["wolf"])
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .OptFeature(
                name: "dog",
                prerequisite: "wolf",
                entries: ["wolf"],
            ))
    }
}
