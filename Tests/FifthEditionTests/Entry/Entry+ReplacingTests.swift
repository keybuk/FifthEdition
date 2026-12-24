//
//  Entry+ReplacingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct EntryReplacingTests {
    @Test
    func `Text is replaced wherever it appears`() {
        let entry = Entry.entries(.init(name: "{=x}", entries: ["{@i {=x}} and {=x}", .list(.init(items: ["{=x}"]))]))
        #expect(entry.replacing("{=x}", with: "$5") == .entries(.init(
            name: "$5",
            entries: ["{@i $5} and $5", .list(.init(items: ["$5"]))],
        )))
    }

    @Test
    func `Text that doesn't appear`() {
        #expect(Entry.string("a.b").replacing("a?b", with: "c") == "a.b")
    }
}
