//
//  ItemMastery+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct ItemMasteryListFormatStyleTests {
    @Test
    func `Masteries`() {
        let formatted = ([Sourced(.vex, source: "XPHB"), Sourced(.sap, source: "XPHB")] as Set<Sourced<ItemMastery>>)
            .formatted(.itemMasteries())
        #expect(formatted == "Sap, Vex")
    }

    @Test
    func `Mastery with a note`() {
        let formatted = [Sourced(ItemMastery.vex, source: "XPHB", note: "when thrown")].formatted(.itemMasteries())
        #expect(formatted == "Vex (when thrown)")
    }
}
