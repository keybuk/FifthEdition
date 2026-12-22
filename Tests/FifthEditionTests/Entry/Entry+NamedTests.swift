//
//  Entry+NamedTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Testing
@testable import FifthEdition

struct EntryNamedTests {
    @Test
    func `name is the text of a string`() {
        var entry = Entry.string("Bite")
        #expect(entry.name == "Bite")
        entry.name = "Claw"
        #expect(entry == .string("Claw"))
    }

    @Test
    func `name is the name of an entry object`() {
        var entry = Entry.entries(.init(name: "Bite", entries: ["Bites."]))
        #expect(entry.name == "Bite")
        entry.name = "Claw"
        #expect(entry == .entries(.init(name: "Claw", entries: ["Bites."])))
    }

    @Test
    func `name is empty for an entry object without one`() {
        #expect(Entry.entries(.init(entries: ["Bites."])).name == "")
    }

    @Test
    func `Setting the name of an entry that can't have one leaves it as it is`() {
        var entry = Entry.hr
        entry.name = "Claw"
        #expect(entry == .hr)
    }
}
