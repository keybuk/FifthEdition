//
//  Set+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct SetChangeableTests {
    static let set: Set<Damage> = [.cold, .fire]

    @Test(arguments: [false, true])
    func `append(_:ifMissing:) adds items`(ifMissing: Bool) throws {
        #expect(try Self.set.applying(.append([.fire, .poison], ifMissing: ifMissing)) == [.cold, .fire, .poison])
    }

    @Test
    func `remove(_:force:) removes items`() throws {
        #expect(try Self.set.applying(.remove([.fire])) == [.cold])
    }

    @Test
    func `remove(_:force:) throws on a missing item`() {
        #expect(throws: CopyError.missingItem) {
            try Self.set.applying(.remove([.fire, .poison]))
        }
    }

    @Test
    func `remove(_:force:) ignores a missing item when forced`() throws {
        #expect(try Self.set.applying(.remove([.fire, .poison], force: true)) == [.cold])
    }

    @Test
    func `removeAll removes every item`() throws {
        #expect(try Self.set.applying(.removeAll) == [])
    }

    @Test
    func `replace(_:with:) replaces an item`() throws {
        #expect(try Self.set.applying(.replace(.fire, with: [.acid, .poison])) == [.cold, .acid, .poison])
    }

    @Test
    func `replace(_:with:) throws on a missing item`() {
        #expect(throws: CopyError.missingItem) {
            try Self.set.applying(.replace(.poison, with: [.acid]))
        }
    }

    @Test
    func `replaceOnly(with:) replaces the only item`() throws {
        #expect(try Set<Damage>([.fire]).applying(.replaceOnly(with: [.acid])) == [.acid])
    }

    @Test(arguments: [set, []])
    func `replaceOnly(with:) throws without exactly one item`(set: Set<Damage>) {
        #expect(throws: CopyError.missingItem) {
            try set.applying(.replaceOnly(with: [.acid]))
        }
    }
}
