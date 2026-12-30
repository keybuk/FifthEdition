//
//  Array+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct ArrayChangeableTests {
    @Test
    func `applying(each:) changes each element`() throws {
        let texts = ["{@hit 1}", "{@hit 2}"]
        #expect(try texts.applying(each: .addToHit(1)) == ["{@hit 2}", "{@hit 3}"])
    }
}

struct ArrayListChangeTests {
    static let list: [NamedItem] = ["Bite", "Claw", "Tail"]

    @Test
    func `append(_:ifMissing:) adds items to the end`() throws {
        #expect(try Self.list.applying(.append(["Claw", "Wing"])) == ["Bite", "Claw", "Tail", "Claw", "Wing"])
    }

    @Test
    func `append(_:ifMissing:) leaves out items the list holds when ifMissing`() throws {
        #expect(try Self.list.applying(.append(["Claw", "Wing"], ifMissing: true)) == ["Bite", "Claw", "Tail", "Wing"])
    }

    @Test
    func `change(_:_:) changes the item a target finds`() throws {
        let list: [NamedItem] = ["{@hit 1}", "{@hit 2}"]
        #expect(try list.applying(.change(.index(1), .addToHit(1))) == ["{@hit 1}", "{@hit 3}"])
    }

    @Test
    func `change(_:_:) throws when the target finds nothing`() {
        #expect(throws: CopyError.missingName("Wing")) {
            try Self.list.applying(.change(.named("Wing"), .addToHit(1)))
        }
    }

    @Test
    func `each(_:) changes each item`() throws {
        let list: [NamedItem] = ["{@hit 1}", "{@hit 2}"]
        #expect(try list.applying(.each(.addToHit(1))) == ["{@hit 2}", "{@hit 3}"])
    }

    @Test
    func `insert(_:at:) inserts items before an index`() throws {
        #expect(try Self.list.applying(.insert(["Wing"], at: 1)) == ["Bite", "Wing", "Claw", "Tail"])
        #expect(try Self.list.applying(.insert(["Wing"], at: 0)) == ["Wing", "Bite", "Claw", "Tail"])
    }

    @Test
    func `insert(_:at:) adds items to the end at index -1`() throws {
        #expect(try Self.list.applying(.insert(["Wing"], at: -1)) == ["Bite", "Claw", "Tail", "Wing"])
    }

    @Test
    func `remove(_:force:) removes items`() throws {
        #expect(try Self.list.applying(.remove(["Claw"])) == ["Bite", "Tail"])
    }

    @Test
    func `remove(_:force:) throws on a missing item`() {
        #expect(throws: CopyError.missingItem) {
            try Self.list.applying(.remove(["Claw", "Wing"]))
        }
    }

    @Test
    func `remove(_:force:) ignores a missing item when forced`() throws {
        #expect(try Self.list.applying(.remove(["Claw", "Wing"], force: true)) == ["Bite", "Tail"])
    }

    @Test
    func `removeNamed(_:force:) removes the items with names`() throws {
        #expect(try Self.list.applying(.removeNamed(["Bite", "Tail"])) == ["Claw"])
    }

    @Test
    func `removeNamed(_:force:) throws on a missing name`() {
        #expect(throws: CopyError.missingName("Wing")) {
            try Self.list.applying(.removeNamed(["Wing"]))
        }
    }

    @Test
    func `removeNamed(_:force:) ignores a missing name when forced`() throws {
        #expect(try Self.list.applying(.removeNamed(["Wing", "Bite"], force: true)) == ["Claw", "Tail"])
    }

    @Test
    func `removeAll removes every item`() throws {
        #expect(try Self.list.applying(.removeAll) == [])
    }

    @Test
    func `replaceAll(with:) replaces every item`() throws {
        #expect(try Self.list.applying(.replaceAll(with: ["Gnaw"])) == ["Gnaw"])
    }

    @Test
    func `rename(_:) renames items`() throws {
        #expect(try Self.list.applying(.rename(["Claw": "Talon"])) == ["Bite", "Talon", "Tail"])
    }

    @Test
    func `rename(_:) throws on a missing name`() {
        #expect(throws: CopyError.missingName("Wing")) {
            try Self.list.applying(.rename(["Wing": "Talon"]))
        }
    }

    @Test(arguments: [
        ListChange<NamedItem>.Target.index(1),
        .named("Claw"),
        .matching("^Cl"),
    ])
    func `replace(_:with:orAppend:) replaces the item a target finds`(target: ListChange<NamedItem>.Target) throws {
        #expect(try Self.list.applying(.replace(target, with: ["Talon", "Wing"])) == ["Bite", "Talon", "Wing", "Tail"])
    }

    @Test(arguments: [
        (ListChange<NamedItem>.Target.index(1000), CopyError.missingIndex(1000)),
        (.named("Wing"), .missingName("Wing")),
        (.matching("^W"), .missingName("^W")),
    ])
    func `replace(_:with:orAppend:) throws when the target finds nothing`(target: ListChange<NamedItem>.Target,
                                                                          error: CopyError)
    {
        #expect(throws: error) {
            try Self.list.applying(.replace(target, with: ["Talon"]))
        }
    }

    @Test
    func `replace(_:with:orAppend:) appends when the target finds nothing and orAppend`() throws {
        #expect(try Self.list.applying(.replace(.named("Wing"), with: ["Talon"], orAppend: true)) ==
            ["Bite", "Claw", "Tail", "Talon"])
    }

    @Test
    func `apply(_:) leaves the list as it was when it throws`() {
        var list = Self.list
        #expect(throws: CopyError.missingName("Wing")) {
            try list.apply(.removeNamed(["Claw", "Wing"]))
        }
        #expect(list == Self.list)
    }
}
