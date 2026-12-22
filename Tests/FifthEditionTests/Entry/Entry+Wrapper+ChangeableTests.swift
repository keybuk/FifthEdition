//
//  Entry+Wrapper+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryWrapperChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.Wrapper(name: "wolf", wrapped: "wolf", wrappeds: ["wolf"])
        #expect(try value.applying(Self.change) == Entry.Wrapper(name: "wolf", wrapped: "dog", wrappeds: ["dog"]))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.Wrapper(name: "wolf", wrapped: "wolf", wrappeds: ["wolf"])
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .Wrapper(
                name: "dog",
                wrapped: "wolf",
                wrappeds: ["wolf"],
            ))
    }
}
