//
//  SourcedTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct SourcedComparableTests {
    @Test
    func `Values compare before sources`() {
        #expect(Sourced(ItemProperty.finesse, source: "XPHB") < Sourced(ItemProperty.light))
        #expect(!(Sourced(ItemProperty.light) < Sourced(ItemProperty.finesse, source: "XPHB")))
    }

    @Test
    func `Equal values compare by source`() {
        #expect(Sourced(ItemProperty.light) < Sourced(ItemProperty.light, source: "XPHB"))
    }

    @Test
    func `Equal values don't compare less than each other`() {
        #expect(!(Sourced(ItemProperty.light) < Sourced(ItemProperty.light)))
    }
}

struct SourcedUIDTests {
    @Test
    func `uid has the raw value and source`() {
        #expect(Sourced(ItemType.meleeWeapon, source: "XPHB").uid == "M|XPHB")
    }
}
