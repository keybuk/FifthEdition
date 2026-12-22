//
//  Entry+Link+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct EntryLinkChangeableTests {
    static let change = TextChange.replace(Replacement("wolf", replacement: "dog"))

    @Test
    func `applying(_:) changes the text of the entries, and not the name`() throws {
        let value = Entry.Link(name: "wolf", entry: "wolf", href: .internal(.init(path: "bestiary.html")))
        #expect(try value.applying(Self.change) == Entry.Link(
            name: "wolf",
            entry: "dog",
            href: .internal(.init(path: "bestiary.html")),
        ))
    }

    @Test
    func `applying(_:) changes only the name of a change in the name`() throws {
        let value = Entry.Link(name: "wolf", entry: "wolf", href: .internal(.init(path: "bestiary.html")))
        #expect(try value.applying(TextChange.replace(Replacement("wolf", replacement: "dog"), in: [.name])) == Entry
            .Link(
                name: "dog",
                entry: "wolf",
                href: .internal(.init(path: "bestiary.html")),
            ))
    }
}
