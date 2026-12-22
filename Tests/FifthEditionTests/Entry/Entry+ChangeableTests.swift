//
//  Entry+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes a string entry`() throws {
        let value = Entry.string("The wolf bites.")
        #expect(try value.applying(Self.change) == "The dog bites.")
    }

    @Test
    func `applying(_:) changes an entry object`() throws {
        let value = Entry.inset(.init(name: "wolf", entries: ["wolf"]))
        #expect(try value.applying(Self.change) == .inset(.init(name: "wolf", entries: ["dog"])))
    }

    @Test
    func `applying(_:) leaves an entry without text as it is`() throws {
        let value = Entry.integer(1200)
        #expect(try value.applying(Self.change) == .integer(1200))
    }

    @Test
    func `applying(_:) leaves a string entry alone when the change doesn't reach text`() throws {
        let value = Entry.string("wolf")
        #expect(try value
            .applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.entries])) == "wolf")
    }
}
