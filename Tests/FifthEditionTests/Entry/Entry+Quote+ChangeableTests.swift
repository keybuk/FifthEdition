//
//  Entry+Quote+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryQuoteChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.Quote(name: "wolf", entries: ["wolf"], by: ["wolf"], from: "wolf")
        #expect(try value.applying(Self.change) == Entry.Quote(
            name: "wolf",
            entries: ["dog"],
            by: ["dog"],
            from: "dog",
        ))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.Quote(name: "wolf", entries: ["wolf"], by: ["wolf"], from: "wolf")
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .Quote(
                name: "dog",
                entries: ["wolf"],
                by: ["wolf"],
                from: "wolf",
            ))
    }
}
