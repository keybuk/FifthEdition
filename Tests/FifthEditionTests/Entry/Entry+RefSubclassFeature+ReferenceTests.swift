//
//  Entry+RefSubclassFeature+ReferenceTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Testing
@testable import FifthEdition

struct EntryRefSubclassFeatureReferenceTests {
    @Test
    func `reference is to content of entry`() {
        let entry = Entry.RefSubclassFeature("Frenzy|Barbarian||Berserker||3")
        #expect(entry.displayName == "Frenzy")
        #expect(entry.reference == .subclassFeature(
            name: "Frenzy",
            className: "Barbarian",
            classSource: "PHB",
            subclassName: "Berserker",
            subclassSource: "PHB",
            level: 3,
            source: "PHB",
        ))
    }
}
