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
}
