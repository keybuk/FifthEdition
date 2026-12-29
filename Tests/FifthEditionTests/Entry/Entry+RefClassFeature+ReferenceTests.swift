//
//  Entry+RefClassFeature+ReferenceTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct EntryRefClassFeatureReferenceTests {
    @Test
    func `reference is to content of entry`() {
        let entry = Entry.RefClassFeature("Rage|Barbarian||1")
        #expect(entry.displayName == "Rage")
        #expect(entry.reference == .classFeature(
            name: "Rage",
            className: "Barbarian",
            classSource: "PHB",
            level: 1,
            source: "PHB",
        ))
    }
}
